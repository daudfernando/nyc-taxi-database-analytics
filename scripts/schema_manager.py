import logging
from pathlib import Path
import time

from scripts.database import DatabaseConnection


class SchemaManager:
    def __init__(self, database: DatabaseConnection, sql_dir: Path):
        self.database = database
        self.sql_dir = sql_dir

    def bootstrap(self) -> None:
        started = time.monotonic()
        sql_files = sorted(self.sql_dir.glob("*.sql"))
        if len(sql_files) != 7:
            raise RuntimeError(
                f"Harus ada 7 file SQL init, ditemukan {len(sql_files)}"
            )
        for sql_file in sql_files:
            self.database.execute_file(sql_file)
        logging.info(
            "Database bootstrap completed | files=%s | duration=%.3f seconds",
            len(sql_files),
            time.monotonic() - started,
        )


class SilverTransformer:
    def __init__(self, database: DatabaseConnection):
        self.database = database

    def run(self, run_id: int) -> None:
        started = time.monotonic()
        logging.info("Refresh Silver dan data quality dimulai")
        with self.database.connect() as connection:
            connection.execute("SELECT silver.refresh_silver(%s)", (run_id,))
            with connection.cursor() as cursor:
                cursor.execute(
                    """
                    SELECT severity, error_type, count(*)
                    FROM silver.data_quality_issues
                    GROUP BY severity, error_type
                    ORDER BY count(*) DESC, severity, error_type
                    """
                )
                issue_breakdown = cursor.fetchall()
                cursor.execute(
                    """
                    SELECT
                        (SELECT count(*) FROM silver.taxi_zones),
                        (SELECT count(*) FROM silver.taxi_trips_cleaned),
                        (SELECT count(*) FROM silver.data_quality_issues)
                    """
                )
                zone_count, cleaned_count, issue_count = cursor.fetchone()
        logging.info(
            "Silver summary | zones=%s | cleaned_trips=%s | quality_issues=%s",
            f"{zone_count:,}",
            f"{cleaned_count:,}",
            f"{issue_count:,}",
        )
        for severity, error_type, count in issue_breakdown:
            logging.info(
                "DQ DETAIL | severity=%s | error_type=%s | rows=%s",
                severity,
                error_type,
                f"{count:,}",
            )
        logging.info(
            "Refresh Silver selesai dalam %.3f detik",
            time.monotonic() - started,
        )


class GoldMartBuilder:
    def __init__(self, database: DatabaseConnection):
        self.database = database

    def run(self) -> None:
        started = time.monotonic()
        logging.info("Refresh Gold mart dimulai")
        with self.database.connect() as connection:
            connection.execute("SELECT gold.refresh_marts()")
            with connection.cursor() as cursor:
                cursor.execute(
                    """
                    SELECT *
                    FROM (
                        VALUES
                            ('daily_trip_summary',
                             (SELECT count(*) FROM gold.daily_trip_summary)),
                            ('zone_performance_summary',
                             (SELECT count(*) FROM gold.zone_performance_summary)),
                            ('payment_behavior_summary',
                             (SELECT count(*) FROM gold.payment_behavior_summary)),
                            ('route_performance_summary',
                             (SELECT count(*) FROM gold.route_performance_summary))
                    ) AS mart(mart_name, row_count)
                    ORDER BY mart_name
                    """
                )
                mart_counts = cursor.fetchall()
        for mart_name, row_count in mart_counts:
            logging.info(
                "GOLD DETAIL | mart=%s | rows=%s",
                mart_name,
                f"{row_count:,}",
            )
        logging.info(
            "Refresh Gold mart selesai dalam %.3f detik",
            time.monotonic() - started,
        )
