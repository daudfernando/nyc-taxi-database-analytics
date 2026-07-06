from datetime import datetime, timezone
import json

from scripts.database import DatabaseConnection


class LoadAuditRepository:
    def __init__(self, database: DatabaseConnection):
        self.database = database

    def start_pipeline(self) -> int:
        with self.database.connect() as connection:
            with connection.cursor() as cursor:
                cursor.execute(
                    """
                    INSERT INTO audit.pipeline_run (started_at, status, current_stage)
                    VALUES (%s, 'running', 'bootstrap')
                    RETURNING run_id
                    """,
                    (datetime.now(timezone.utc),),
                )
                return int(cursor.fetchone()[0])

    def update_stage(self, run_id: int, stage: str) -> None:
        with self.database.connect() as connection:
            connection.execute(
                """
                UPDATE audit.pipeline_run
                SET current_stage = %s
                WHERE run_id = %s
                """,
                (stage, run_id),
            )

    def finish_pipeline(
        self,
        run_id: int,
        status: str,
        message: str,
        row_counts: dict[str, int] | None = None,
    ) -> None:
        with self.database.connect() as connection:
            connection.execute(
                """
                UPDATE audit.pipeline_run
                SET completed_at = %s,
                    status = %s,
                    message = %s,
                    row_counts = %s::jsonb
                WHERE run_id = %s
                """,
                (
                    datetime.now(timezone.utc),
                    status,
                    message,
                    json.dumps(row_counts or {}),
                    run_id,
                ),
            )

    def record_load(
        self,
        run_id: int,
        source_file: str,
        target_table: str,
        status: str,
        rows_read: int,
        rows_loaded: int,
        rows_rejected: int,
        duration_seconds: float,
        message: str = "",
    ) -> None:
        with self.database.connect() as connection:
            connection.execute(
                """
                INSERT INTO audit.load_audit (
                    run_id, source_file, target_table, started_at, completed_at,
                    status, rows_read, rows_loaded, rows_rejected,
                    duration_seconds, message
                )
                VALUES (
                    %s, %s, %s, now(), now(), %s, %s, %s, %s, %s, %s
                )
                """,
                (
                    run_id,
                    source_file,
                    target_table,
                    status,
                    rows_read,
                    rows_loaded,
                    rows_rejected,
                    duration_seconds,
                    message,
                ),
            )
