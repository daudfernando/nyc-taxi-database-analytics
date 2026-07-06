# Q10 — Data quality issue apa yang paling banyak berdasarkan error_type?

- SQL: `queries/q10_data_quality_issues.sql`
- Executed at: `2026-07-05T23:25:27.049772+00:00`
- Pipeline run ID: `4`
- Result rows: `12`

## Hasil

| severity | error_type | issue_count | issue_percentage |
| --- | --- | --- | --- |
| warning | passenger_count_missing | 1088058 | 80.3208 |
| error | distance_invalid | 125738 | 9.2820 |
| error | duration_invalid | 45070 | 3.3271 |
| error | total_amount_invalid | 39984 | 2.9516 |
| error | fare_invalid | 39463 | 2.9132 |
| warning | passenger_count_zero | 14787 | 1.0916 |
| warning | duration_outlier | 1309 | 0.0966 |
| warning | distance_outlier | 162 | 0.0120 |
| warning | fare_outlier | 59 | 0.0044 |
| error | pickup_outside_january_2026 | 7 | 0.0005 |
| warning | total_amount_outlier | 2 | 0.0001 |
| warning | passenger_count_outlier | 1 | 0.0001 |

## Insight

Query menghasilkan 12 baris. Baris teratas berdasarkan urutan SQL menunjukkan severity=warning, error_type=passenger_count_missing, issue_count=1088058, issue_percentage=80.3208.
