from contextlib import contextmanager
import logging
import time
from pathlib import Path
from typing import Iterator, Sequence

import psycopg
from psycopg import Connection


class DatabaseConnection:
    def __init__(self, dsn: str, retries: int = 30, retry_seconds: int = 2):
        self.dsn = dsn
        self.retries = retries
        self.retry_seconds = retry_seconds

    def wait_until_ready(self) -> None:
        last_error: Exception | None = None
        for attempt in range(1, self.retries + 1):
            try:
                with psycopg.connect(self.dsn, connect_timeout=5):
                    logging.info("PostgreSQL siap pada percobaan %s", attempt)
                    return
            except psycopg.OperationalError as exc:
                last_error = exc
                logging.info(
                    "Menunggu PostgreSQL (%s/%s)", attempt, self.retries
                )
                time.sleep(self.retry_seconds)
        raise RuntimeError("PostgreSQL tidak siap") from last_error

    @contextmanager
    def connect(self) -> Iterator[Connection]:
        with psycopg.connect(self.dsn) as connection:
            yield connection

    def execute_file(
        self,
        sql_path: Path,
        params: Sequence[object] | None = None,
    ) -> None:
        sql_text = sql_path.read_text(encoding="utf-8")
        started = time.monotonic()
        logging.info(
            "SQL START | file=%s | bytes=%s",
            sql_path,
            f"{len(sql_text.encode('utf-8')):,}",
        )
        with self.connect() as connection:
            with connection.cursor() as cursor:
                cursor.execute(sql_text, params)
        logging.info(
            "SQL COMPLETED | file=%s | duration=%.3f seconds",
            sql_path,
            time.monotonic() - started,
        )

    def fetch_value(
        self,
        query: str,
        params: Sequence[object] | None = None,
    ) -> object:
        with self.connect() as connection:
            with connection.cursor() as cursor:
                cursor.execute(query, params)
                row = cursor.fetchone()
                return None if row is None else row[0]
