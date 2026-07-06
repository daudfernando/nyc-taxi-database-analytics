from pathlib import Path
import re
import unittest


ROOT = Path(__file__).resolve().parents[1]


class ProjectContractTest(unittest.TestCase):
    def test_has_exactly_23_business_queries(self):
        query_files = sorted((ROOT / "queries").glob("q*.sql"))
        self.assertEqual(23, len(query_files))
        expected_ids = [f"q{number:02d}" for number in range(1, 24)]
        actual_ids = [path.stem.split("_", 1)[0] for path in query_files]
        self.assertEqual(expected_ids, actual_ids)

    def test_queries_have_question_and_order_by(self):
        for query_path in sorted((ROOT / "queries").glob("q*.sql")):
            sql = query_path.read_text(encoding="utf-8")
            self.assertRegex(sql, r"(?im)^-- Question:")
            self.assertRegex(sql, r"(?i)\bORDER\s+BY\b")
            self.assertNotRegex(sql, r"(?i)\bTODO\b|\bPLACEHOLDER\b")

    def test_has_seven_init_sql_files(self):
        sql_files = sorted((ROOT / "db" / "init").glob("*.sql"))
        self.assertEqual(7, len(sql_files))

    def test_queries_do_not_read_bronze_except_quality_context(self):
        for query_path in sorted((ROOT / "queries").glob("q*.sql")):
            sql = query_path.read_text(encoding="utf-8")
            self.assertNotIn("bronze.", sql.lower(), query_path.name)

    def test_compose_has_healthcheck_and_persistent_volume(self):
        compose = (ROOT / "docker-compose.yml").read_text(encoding="utf-8")
        self.assertIn("healthcheck:", compose)
        self.assertIn("nyc_taxi_pgdata", compose)


if __name__ == "__main__":
    unittest.main()
