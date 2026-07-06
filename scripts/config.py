from dataclasses import dataclass
import os
from pathlib import Path

from dotenv import load_dotenv


load_dotenv()


@dataclass(frozen=True)
class Settings:
    postgres_db: str = os.getenv("POSTGRES_DB", "nyc_taxi_analytics")
    postgres_user: str = os.getenv("POSTGRES_USER", "taxi_user")
    postgres_password: str = os.getenv("POSTGRES_PASSWORD", "taxi_password")
    postgres_host: str = os.getenv("POSTGRES_HOST", "localhost")
    postgres_port: int = int(os.getenv("POSTGRES_PORT", "5433"))

    data_url: str = os.getenv(
        "DATA_URL",
        "https://d37ci6vzurychx.cloudfront.net/trip-data/yellow_tripdata_2026-01.parquet",
    )
    zone_url: str = os.getenv(
        "ZONE_URL",
        "https://d37ci6vzurychx.cloudfront.net/misc/taxi_zone_lookup.csv",
    )
    taxi_raw_path: Path = Path(
        os.getenv("TAXI_RAW_PATH", "data/raw/yellow_tripdata_2026-01.parquet")
    )
    zone_raw_path: Path = Path(
        os.getenv("ZONE_RAW_PATH", "data/raw/taxi_zone_lookup.csv")
    )
    query_dir: Path = Path(os.getenv("QUERY_DIR", "queries"))
    query_result_dir: Path = Path(os.getenv("QUERY_RESULT_DIR", "query_results"))
    log_path: Path = Path(os.getenv("LOG_PATH", "logs/pipeline.log"))
    load_batch_size: int = int(os.getenv("LOAD_BATCH_SIZE", "100000"))

    @property
    def dsn(self) -> str:
        return (
            f"host={self.postgres_host} port={self.postgres_port} "
            f"dbname={self.postgres_db} user={self.postgres_user} "
            f"password={self.postgres_password}"
        )

    def ensure_directories(self) -> None:
        for path in (
            self.taxi_raw_path.parent,
            self.zone_raw_path.parent,
            self.query_result_dir / "csv",
            self.query_result_dir / "markdown",
            self.log_path.parent,
        ):
            path.mkdir(parents=True, exist_ok=True)
