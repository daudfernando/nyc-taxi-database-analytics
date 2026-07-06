from io import StringIO
import logging
from pathlib import Path
import time

import pandas as pd
import pyarrow.parquet as pq

from scripts.audit_repository import LoadAuditRepository
from scripts.database import DatabaseConnection


TRIP_SOURCE_COLUMNS = [
    "VendorID",
    "tpep_pickup_datetime",
    "tpep_dropoff_datetime",
    "passenger_count",
    "trip_distance",
    "RatecodeID",
    "store_and_fwd_flag",
    "PULocationID",
    "DOLocationID",
    "payment_type",
    "fare_amount",
    "extra",
    "mta_tax",
    "tip_amount",
    "tolls_amount",
    "improvement_surcharge",
    "total_amount",
    "congestion_surcharge",
    "Airport_fee",
    "cbd_congestion_fee",
]

TRIP_TARGET_COLUMNS = [
    "source_file",
    "source_row_number",
    "vendor_id",
    "tpep_pickup_datetime",
    "tpep_dropoff_datetime",
    "passenger_count",
    "trip_distance",
    "ratecode_id",
    "store_and_fwd_flag",
    "pu_location_id",
    "do_location_id",
    "payment_type",
    "fare_amount",
    "extra",
    "mta_tax",
    "tip_amount",
    "tolls_amount",
    "improvement_surcharge",
    "total_amount",
    "congestion_surcharge",
    "airport_fee",
    "cbd_congestion_fee",
]


class BronzeLoader:
    def __init__(
        self,
        database: DatabaseConnection,
        audit: LoadAuditRepository,
        batch_size: int = 100_000,
    ):
        self.database = database
        self.audit = audit
        self.batch_size = batch_size

    @staticmethod
    def _csv_payload(frame: pd.DataFrame) -> StringIO:
        payload = StringIO()
        frame.to_csv(payload, index=False, header=False, na_rep="\\N")
        payload.seek(0)
        return payload

    def load_zones(self, path: Path, run_id: int) -> int:
        started = time.monotonic()
        logging.info("Bronze zone load started | source=%s", path)
        frame = pd.read_csv(path, keep_default_na=False)
        frame.columns = ["location_id", "borough", "zone", "service_zone"]
        frame["source_file"] = path.name
        logging.info(
            "Bronze zone source profile | rows=%s | columns=%s",
            f"{len(frame):,}",
            len(frame.columns) - 1,
        )

        with self.database.connect() as connection:
            with connection.cursor() as cursor:
                cursor.execute("TRUNCATE bronze.raw_taxi_zones")
                with cursor.copy(
                    """
                    COPY bronze.raw_taxi_zones (
                        location_id, borough, zone, service_zone, source_file
                    )
                    FROM STDIN WITH (FORMAT CSV, NULL '\\N')
                    """
                ) as copy:
                    payload = self._csv_payload(frame)
                    while chunk := payload.read(1024 * 1024):
                        copy.write(chunk)

        row_count = len(frame)
        self.audit.record_load(
            run_id,
            path.name,
            "bronze.raw_taxi_zones",
            "success",
            row_count,
            row_count,
            0,
            time.monotonic() - started,
        )
        logging.info(
            "Bronze zone load completed | rows=%s | duration=%.3f seconds",
            f"{row_count:,}",
            time.monotonic() - started,
        )
        return row_count

    def load_trips(self, path: Path, run_id: int) -> int:
        started = time.monotonic()
        parquet_file = pq.ParquetFile(path)
        expected_rows = parquet_file.metadata.num_rows
        logging.info(
            "Bronze trip load started | source=%s | rows=%s | columns=%s "
            "| row_groups=%s | batch_size=%s",
            path,
            f"{expected_rows:,}",
            parquet_file.metadata.num_columns,
            parquet_file.metadata.num_row_groups,
            f"{self.batch_size:,}",
        )

        existing_rows = int(
            self.database.fetch_value(
                """
                SELECT count(*)
                FROM bronze.raw_taxi_trips
                WHERE source_file = %s
                """,
                (path.name,),
            )
            or 0
        )
        if existing_rows == expected_rows:
            self.audit.record_load(
                run_id,
                path.name,
                "bronze.raw_taxi_trips",
                "skipped",
                expected_rows,
                0,
                0,
                time.monotonic() - started,
                "Source sudah dimuat lengkap; idempotent skip.",
            )
            logging.info(
                "Bronze trip idempotent skip | existing=%s | expected=%s "
                "| duration=%.3f seconds",
                f"{existing_rows:,}",
                f"{expected_rows:,}",
                time.monotonic() - started,
            )
            return existing_rows

        loaded_rows = 0
        with self.database.connect() as connection:
            with connection.cursor() as cursor:
                cursor.execute(
                    "DELETE FROM bronze.raw_taxi_trips WHERE source_file = %s",
                    (path.name,),
                )
                copy_sql = (
                    "COPY bronze.raw_taxi_trips ("
                    + ", ".join(TRIP_TARGET_COLUMNS)
                    + ") FROM STDIN WITH (FORMAT CSV, NULL '\\N')"
                )
                with cursor.copy(copy_sql) as copy:
                    for record_batch in parquet_file.iter_batches(
                        batch_size=self.batch_size,
                        columns=TRIP_SOURCE_COLUMNS,
                    ):
                        frame = record_batch.to_pandas()
                        frame.insert(0, "source_row_number", range(
                            loaded_rows + 1,
                            loaded_rows + len(frame) + 1,
                        ))
                        frame.insert(0, "source_file", path.name)
                        frame.columns = TRIP_TARGET_COLUMNS
                        payload = self._csv_payload(frame)
                        while chunk := payload.read(1024 * 1024):
                            copy.write(chunk)
                        loaded_rows += len(frame)
                        logging.info(
                            "Bronze trip progress: %s / %s",
                            f"{loaded_rows:,}",
                            f"{expected_rows:,}",
                        )

        if loaded_rows != expected_rows:
            raise RuntimeError(
                f"Row Parquet {expected_rows:,} != row loaded {loaded_rows:,}"
            )

        self.audit.record_load(
            run_id,
            path.name,
            "bronze.raw_taxi_trips",
            "success",
            expected_rows,
            loaded_rows,
            0,
            time.monotonic() - started,
        )
        logging.info(
            "Bronze trip load completed | rows=%s | duration=%.3f seconds",
            f"{loaded_rows:,}",
            time.monotonic() - started,
        )
        return loaded_rows

    def run(self, taxi_path: Path, zone_path: Path, run_id: int) -> dict[str, int]:
        started = time.monotonic()
        counts = {
            "bronze.raw_taxi_zones": self.load_zones(zone_path, run_id),
            "bronze.raw_taxi_trips": self.load_trips(taxi_path, run_id),
        }
        logging.info(
            "Bronze stage completed | zones=%s | trips=%s | duration=%.3f seconds",
            f"{counts['bronze.raw_taxi_zones']:,}",
            f"{counts['bronze.raw_taxi_trips']:,}",
            time.monotonic() - started,
        )
        return counts
