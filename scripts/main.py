import logging
from pathlib import Path
import sys
import time


PROJECT_ROOT = Path(__file__).resolve().parents[1]
if str(PROJECT_ROOT) not in sys.path:
    sys.path.insert(0, str(PROJECT_ROOT))

from scripts.audit_repository import LoadAuditRepository
from scripts.bronze_loader import BronzeLoader
from scripts.config import Settings
from scripts.database import DatabaseConnection
from scripts.extract import RawDataExtractor
from scripts.query_runner import QueryRunner
from scripts.schema_manager import GoldMartBuilder, SchemaManager, SilverTransformer


def configure_logging(log_path: Path) -> None:
    log_path.parent.mkdir(parents=True, exist_ok=True)
    logging.basicConfig(
        level=logging.INFO,
        format="%(asctime)s - %(levelname)s - %(message)s",
        handlers=[
            # Sama seperti Capstone 1: setiap run dimulai dari log yang bersih.
            logging.FileHandler(log_path, mode="w", encoding="utf-8"),
            logging.StreamHandler(sys.stdout),
        ],
        force=True,
    )


def collect_row_counts(database: DatabaseConnection) -> dict[str, int]:
    tables = [
        "bronze.raw_taxi_trips",
        "bronze.raw_taxi_zones",
        "silver.taxi_trips_cleaned",
        "silver.taxi_zones",
        "silver.data_quality_issues",
        "gold.daily_trip_summary",
        "gold.zone_performance_summary",
        "gold.payment_behavior_summary",
        "gold.route_performance_summary",
    ]
    return {
        table: int(database.fetch_value(f"SELECT count(*) FROM {table}") or 0)
        for table in tables
    }


def main() -> None:
    settings = Settings()
    settings.ensure_directories()
    configure_logging(settings.log_path)
    started = time.monotonic()
    logging.info("=" * 80)
    logging.info("STARTING PIPELINE - NYC TAXI DATABASE ANALYTICS")
    logging.info("=" * 80)
    logging.info("DATA_URL=%s", settings.data_url)
    logging.info("ZONE_URL=%s", settings.zone_url)
    logging.info("TAXI_RAW_PATH=%s", settings.taxi_raw_path)
    logging.info("ZONE_RAW_PATH=%s", settings.zone_raw_path)
    logging.info("QUERY_DIR=%s", settings.query_dir)
    logging.info("QUERY_RESULT_DIR=%s", settings.query_result_dir)
    logging.info(
        "POSTGRES_TARGET=%s:%s/%s",
        settings.postgres_host,
        settings.postgres_port,
        settings.postgres_db,
    )
    logging.info("LOAD_BATCH_SIZE=%s", f"{settings.load_batch_size:,}")

    logging.info("-" * 80)
    logging.info("STAGE 1/7 START - EXTRACT RAW DATA")
    extractor = RawDataExtractor()
    extractor.run(
        settings.data_url,
        settings.taxi_raw_path,
        settings.zone_url,
        settings.zone_raw_path,
    )
    logging.info("STAGE 1/7 COMPLETED - EXTRACT RAW DATA")

    logging.info("-" * 80)
    logging.info("STAGE 2/7 START - DATABASE BOOTSTRAP")
    database = DatabaseConnection(settings.dsn)
    database.wait_until_ready()
    schema = SchemaManager(database, PROJECT_ROOT / "db" / "init")
    schema.bootstrap()
    logging.info("STAGE 2/7 COMPLETED - DATABASE BOOTSTRAP")

    audit = LoadAuditRepository(database)
    run_id = audit.start_pipeline()
    logging.info("Pipeline run ID: %s", run_id)

    try:
        logging.info("-" * 80)
        logging.info("STAGE 3/7 START - LOAD BRONZE")
        audit.update_stage(run_id, "bronze_load")
        loader = BronzeLoader(database, audit, settings.load_batch_size)
        loader.run(settings.taxi_raw_path, settings.zone_raw_path, run_id)
        logging.info("STAGE 3/7 COMPLETED - LOAD BRONZE")

        logging.info("-" * 80)
        logging.info("STAGE 4/7 START - SILVER AND DATA QUALITY")
        audit.update_stage(run_id, "silver_transform")
        SilverTransformer(database).run(run_id)
        logging.info("STAGE 4/7 COMPLETED - SILVER AND DATA QUALITY")

        logging.info("-" * 80)
        logging.info("STAGE 5/7 START - BUILD GOLD MARTS")
        audit.update_stage(run_id, "gold_marts")
        GoldMartBuilder(database).run()
        logging.info("STAGE 5/7 COMPLETED - BUILD GOLD MARTS")

        logging.info("-" * 80)
        logging.info("STAGE 6/7 START - EXECUTE 23 BUSINESS QUERIES")
        audit.update_stage(run_id, "business_queries")
        manifest = QueryRunner(
            database,
            settings.query_dir,
            settings.query_result_dir,
            PROJECT_ROOT / "docs",
        ).run_all(run_id)
        logging.info(
            "Query manifest completed: %s/%s success",
            sum(item["status"] == "success" for item in manifest),
            len(manifest),
        )
        logging.info("STAGE 6/7 COMPLETED - EXECUTE 23 BUSINESS QUERIES")

        logging.info("-" * 80)
        logging.info("STAGE 7/7 START - FINAL VALIDATION")
        row_counts = collect_row_counts(database)
        audit.finish_pipeline(
            run_id,
            "success",
            "Pipeline dan 23 query selesai.",
            row_counts,
        )
        for table, count in row_counts.items():
            logging.info("ROW COUNT | %-38s | %s", table, f"{count:,}")
        logging.info(
            "RESULT FILES | CSV=%s | MARKDOWN=%s | MANIFEST=%s",
            len(list((settings.query_result_dir / "csv").glob("q*.csv"))),
            len(list((settings.query_result_dir / "markdown").glob("q*.md"))),
            settings.query_result_dir / "manifest.csv",
        )
        logging.info("STAGE 7/7 COMPLETED - FINAL VALIDATION")
        logging.info("=" * 80)
        logging.info(
            "PIPELINE COMPLETED SUCCESSFULLY IN %.2f SECONDS",
            time.monotonic() - started,
        )
        logging.info("=" * 80)
    except Exception as exc:
        audit.finish_pipeline(run_id, "failed", str(exc))
        logging.exception("PIPELINE FAILED: %s", exc)
        raise


if __name__ == "__main__":
    main()
