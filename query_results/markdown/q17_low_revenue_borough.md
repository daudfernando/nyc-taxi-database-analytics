# Q17 — Pickup borough mana yang kontribusi revenuenya tidak signifikan dibanding borough lain?

- SQL: `queries/q17_low_revenue_borough.sql`
- Executed at: `2026-07-05T23:25:39.534286+00:00`
- Pipeline run ID: `4`
- Result rows: `8`

## Hasil

| borough | total_trips | total_revenue | revenue_contribution_percentage | below_borough_average |
| --- | --- | --- | --- | --- |
| EWR | 116 | 12864.43 | 0.0123 | True |
| Staten Island | 455 | 23750.55 | 0.0228 | True |
| N/A | 693 | 59703.87 | 0.0572 | True |
| Unknown | 4086 | 122686.55 | 0.1175 | True |
| Bronx | 35305 | 1281398.57 | 1.2275 | True |
| Brooklyn | 146502 | 5166868.71 | 4.9494 | True |
| Queens | 320777 | 20775163.53 | 19.9007 | False |
| Manhattan | 3010213 | 76951537.45 | 73.7126 | False |

## Insight

Query menghasilkan 8 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=EWR, total_trips=116, total_revenue=12864.43, revenue_contribution_percentage=0.0123.
