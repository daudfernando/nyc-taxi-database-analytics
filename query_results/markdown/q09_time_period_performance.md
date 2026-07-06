# Q09 — Berapa jumlah trip, revenue, dan average duration untuk setiap time period?

- SQL: `queries/q09_time_period_performance.sql`
- Executed at: `2026-07-05T23:25:26.549642+00:00`
- Pipeline run ID: `4`
- Result rows: `5`

## Hasil

| time_period | total_trips | total_revenue | average_duration_minutes |
| --- | --- | --- | --- |
| Afternoon | 948953 | 27410128.75 | 18.5919 |
| Evening Rush | 863343 | 25979635.12 | 17.6734 |
| Night | 749762 | 22519151.57 | 15.5669 |
| Morning | 623598 | 18519053.31 | 18.9978 |
| Late Night | 332491 | 9966004.91 | 15.2010 |

## Insight

Query menghasilkan 5 baris. Baris teratas berdasarkan urutan SQL menunjukkan time_period=Afternoon, total_trips=948953, total_revenue=27410128.75, average_duration_minutes=18.5919.
