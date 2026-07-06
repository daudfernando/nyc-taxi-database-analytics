# Q08 — Rute pickup zone ke dropoff zone mana yang paling sering terjadi?

- SQL: `queries/q08_top_routes.sql`
- Executed at: `2026-07-05T23:25:26.529867+00:00`
- Pipeline run ID: `4`
- Result rows: `20`

## Hasil

| pickup_borough | pickup_zone | dropoff_borough | dropoff_zone | total_trips | total_revenue | average_duration |
| --- | --- | --- | --- | --- | --- | --- |
| Manhattan | Upper East Side South | Manhattan | Upper East Side North | 23272 | 374436.78 | 7.9288 |
| Manhattan | Upper East Side North | Manhattan | Upper East Side South | 20164 | 343628.21 | 9.1893 |
| Manhattan | Upper East Side North | Manhattan | Upper East Side North | 16011 | 221404.09 | 5.5154 |
| Manhattan | Upper East Side South | Manhattan | Upper East Side South | 14814 | 213450.74 | 6.1140 |
| Manhattan | Midtown Center | Manhattan | Upper East Side South | 9969 | 188571.26 | 10.1017 |
| Manhattan | Upper East Side South | Manhattan | Midtown Center | 9155 | 167953.99 | 9.9173 |
| Manhattan | Lincoln Square East | Manhattan | Upper West Side South | 8734 | 134465.92 | 6.5035 |
| Manhattan | Upper West Side South | Manhattan | Upper West Side North | 8523 | 121915.91 | 5.5303 |
| Manhattan | Midtown Center | Manhattan | Upper East Side North | 8250 | 196845.52 | 14.3999 |
| Manhattan | Lenox Hill West | Manhattan | Upper East Side North | 8217 | 134407.05 | 8.2872 |
| Manhattan | Upper West Side South | Manhattan | Lincoln Square East | 8194 | 123526.99 | 6.7974 |
| Manhattan | Upper East Side North | Manhattan | Lenox Hill West | 7883 | 139653.90 | 10.1220 |
| Manhattan | Upper East Side South | Manhattan | Lenox Hill West | 7397 | 112376.88 | 6.9616 |
| Manhattan | Upper East Side North | Manhattan | Midtown Center | 7271 | 174323.38 | 15.0106 |
| Manhattan | Penn Station/Madison Sq West | Manhattan | Times Sq/Theatre District | 7253 | 150012.39 | 13.3868 |
| Manhattan | Upper West Side North | Manhattan | Upper West Side South | 7136 | 100705.41 | 5.8844 |
| Manhattan | Upper East Side North | Manhattan | Upper West Side South | 7132 | 130252.47 | 9.5459 |
| Queens | JFK Airport | N/A | Outside of NYC | 7082 | 870835.51 | 39.5374 |
| Manhattan | Upper East Side South | Manhattan | Midtown East | 7038 | 123040.17 | 8.4659 |
| Manhattan | Yorkville West | Manhattan | Upper East Side North | 6710 | 94220.45 | 6.4379 |

## Insight

Query menghasilkan 20 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_borough=Manhattan, pickup_zone=Upper East Side South, dropoff_borough=Manhattan, dropoff_zone=Upper East Side North.
