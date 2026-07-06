import csv
from datetime import datetime, timezone
from decimal import Decimal
import logging
from pathlib import Path
import time
from typing import Any

from scripts.database import DatabaseConnection


class QueryRunner:
    def __init__(
        self,
        database: DatabaseConnection,
        query_dir: Path,
        result_dir: Path,
        docs_dir: Path,
    ):
        self.database = database
        self.query_dir = query_dir
        self.result_dir = result_dir
        self.docs_dir = docs_dir

    @staticmethod
    def _display(value: Any) -> str:
        if value is None:
            return ""
        if isinstance(value, Decimal):
            return format(value, "f")
        return str(value)

    @staticmethod
    def _question(sql_text: str, fallback: str) -> str:
        for line in sql_text.splitlines()[:8]:
            if line.lower().startswith("-- question:"):
                return line.split(":", 1)[1].strip()
        return fallback

    @staticmethod
    def _markdown_table(columns: list[str], rows: list[tuple]) -> str:
        if not rows:
            return "_Query tidak menghasilkan baris._"
        lines = [
            "| " + " | ".join(columns) + " |",
            "| " + " | ".join("---" for _ in columns) + " |",
        ]
        for row in rows[:100]:
            values = [
                QueryRunner._display(value).replace("|", "\\|").replace("\n", " ")
                for value in row
            ]
            lines.append("| " + " | ".join(values) + " |")
        if len(rows) > 100:
            lines.append(f"\n_Tabel Markdown menampilkan 100 dari {len(rows)} baris._")
        return "\n".join(lines)

    @staticmethod
    def _insight(columns: list[str], rows: list[tuple]) -> str:
        if not rows:
            return "Query berhasil, tetapi tidak menemukan record yang memenuhi kondisi."
        first = rows[0]
        highlights = ", ".join(
            f"{column}={QueryRunner._display(value)}"
            for column, value in zip(columns[:4], first[:4])
        )
        return (
            f"Query menghasilkan {len(rows)} baris. Baris teratas berdasarkan urutan "
            f"SQL menunjukkan {highlights}."
        )

    def run_all(self, run_id: int) -> list[dict[str, Any]]:
        query_files = sorted(self.query_dir.glob("q*.sql"))
        if len(query_files) != 23:
            raise RuntimeError(
                f"Harus ada 23 query SQL, ditemukan {len(query_files)}"
            )

        csv_dir = self.result_dir / "csv"
        markdown_dir = self.result_dir / "markdown"
        csv_dir.mkdir(parents=True, exist_ok=True)
        markdown_dir.mkdir(parents=True, exist_ok=True)
        self.docs_dir.mkdir(parents=True, exist_ok=True)

        manifest: list[dict[str, Any]] = []
        summaries: list[str] = []

        for query_path in query_files:
            started = time.monotonic()
            executed_at = datetime.now(timezone.utc).isoformat()
            sql_text = query_path.read_text(encoding="utf-8")
            query_id = query_path.stem.split("_", 1)[0]
            question = self._question(sql_text, query_path.stem)
            csv_path = csv_dir / f"{query_path.stem}.csv"
            markdown_path = markdown_dir / f"{query_path.stem}.md"

            status = "success"
            error = ""
            columns: list[str] = []
            rows: list[tuple] = []
            try:
                logging.info(
                    "QUERY START | id=%s | file=%s | question=%s",
                    query_id.upper(),
                    query_path.name,
                    question,
                )
                with self.database.connect() as connection:
                    with connection.cursor() as cursor:
                        cursor.execute(sql_text)
                        columns = [column.name for column in cursor.description or []]
                        rows = cursor.fetchall() if cursor.description else []

                with csv_path.open("w", encoding="utf-8", newline="") as output:
                    writer = csv.writer(output)
                    writer.writerow(columns)
                    writer.writerows(rows)

                insight = self._insight(columns, rows)
                markdown = (
                    f"# {query_id.upper()} — {question}\n\n"
                    f"- SQL: `queries/{query_path.name}`\n"
                    f"- Executed at: `{executed_at}`\n"
                    f"- Pipeline run ID: `{run_id}`\n"
                    f"- Result rows: `{len(rows)}`\n\n"
                    f"## Hasil\n\n{self._markdown_table(columns, rows)}\n\n"
                    f"## Insight\n\n{insight}\n"
                )
                markdown_path.write_text(markdown, encoding="utf-8")
                summaries.append(
                    f"## {query_id.upper()} — {question}\n\n{insight}\n\n"
                    f"Detail: `markdown/{markdown_path.name}`\n"
                )
                lead_result = self._insight(columns, rows)
                logging.info(
                    "QUERY COMPLETED | id=%s | rows=%s | duration=%.3f seconds "
                    "| csv=%s | markdown=%s",
                    query_id.upper(),
                    f"{len(rows):,}",
                    time.monotonic() - started,
                    csv_path,
                    markdown_path,
                )
                logging.info(
                    "QUERY RESULT | id=%s | %s",
                    query_id.upper(),
                    lead_result,
                )
            except Exception as exc:
                status = "failed"
                error = str(exc)
                logging.exception("%s gagal", query_id)

            manifest.append(
                {
                    "query_id": query_id,
                    "question": question,
                    "sql_file": f"queries/{query_path.name}",
                    "csv_file": f"query_results/csv/{csv_path.name}",
                    "markdown_file": (
                        f"query_results/markdown/{markdown_path.name}"
                    ),
                    "row_count": len(rows),
                    "executed_at": executed_at,
                    "duration_seconds": round(time.monotonic() - started, 3),
                    "status": status,
                    "pipeline_run_id": run_id,
                    "error": error,
                }
            )

        manifest_path = self.result_dir / "manifest.csv"
        with manifest_path.open("w", encoding="utf-8", newline="") as output:
            writer = csv.DictWriter(output, fieldnames=list(manifest[0]))
            writer.writeheader()
            writer.writerows(manifest)

        failed = [item for item in manifest if item["status"] != "success"]
        summary_header = (
            "# Ringkasan Hasil Nyata NYC Taxi Januari 2026\n\n"
            f"- Pipeline run ID: `{run_id}`\n"
            f"- Generated at: `{datetime.now(timezone.utc).isoformat()}`\n"
            f"- Successful queries: `{len(manifest) - len(failed)}/23`\n\n"
            "Semua angka berikut berasal dari eksekusi SQL terhadap PostgreSQL.\n\n"
        )
        summary_text = summary_header + "\n\n".join(summaries)
        (self.result_dir / "summary.md").write_text(
            summary_text,
            encoding="utf-8",
        )
        insight_report = (
            "# Insight Report — NYC Taxi Januari 2026\n\n"
            "Laporan ini dihasilkan dari output SQL aktual di `query_results/`.\n\n"
            + "\n\n".join(summaries)
            + "\n\n## Keterbatasan\n\n"
            "- Analisis hanya mencakup data sumber Januari 2026.\n"
            "- Record berseverity `error` dikeluarkan dari Silver cleaned.\n"
            "- Record berseverity `warning` tetap tersedia dan dapat diaudit.\n"
        )
        (self.docs_dir / "insight_report.md").write_text(
            insight_report,
            encoding="utf-8",
        )

        if failed:
            names = ", ".join(item["query_id"] for item in failed)
            raise RuntimeError(f"Query gagal: {names}")
        return manifest
