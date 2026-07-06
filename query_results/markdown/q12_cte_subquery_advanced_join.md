# Q12 — Zone mana yang mempunyai demand dan revenue di atas rata-rata serta jangkauan destination terbesar?

- SQL: `queries/q12_cte_subquery_advanced_join.sql`
- Executed at: `2026-07-05T23:25:27.339675+00:00`
- Pipeline run ID: `4`
- Result rows: `20`

## Hasil

| borough | zone | total_pickup_trips | total_revenue | distinct_destination_zones |
| --- | --- | --- | --- | --- |
| Queens | JFK Airport | 141616 | 11225004.77 | 259 |
| Queens | LaGuardia Airport | 81396 | 5643355.03 | 252 |
| Manhattan | Midtown Center | 139244 | 3715978.23 | 241 |
| Manhattan | Penn Station/Madison Sq West | 105653 | 2716326.03 | 241 |
| Manhattan | Midtown South | 66047 | 1733435.75 | 241 |
| Manhattan | East Chelsea | 86190 | 2361181.16 | 240 |
| Manhattan | Murray Hill | 87936 | 2232184.54 | 240 |
| Manhattan | Kips Bay | 45645 | 1137226.51 | 238 |
| Manhattan | Clinton East | 78720 | 2012027.20 | 237 |
| Manhattan | Times Sq/Theatre District | 100867 | 2978685.33 | 236 |
| Manhattan | Lenox Hill East | 73000 | 1814039.32 | 234 |
| Manhattan | Midtown East | 103688 | 2663266.01 | 233 |
| Manhattan | East Village | 96406 | 2434242.96 | 233 |
| Manhattan | Lincoln Square East | 104686 | 2442931.96 | 232 |
| Manhattan | Lower East Side | 45052 | 1270622.15 | 232 |
| Manhattan | East Harlem South | 29146 | 752422.33 | 232 |
| Manhattan | Upper East Side South | 152538 | 3295235.36 | 231 |
| Manhattan | Upper East Side North | 145719 | 3276639.50 | 231 |
| Manhattan | Lenox Hill West | 82853 | 1855550.09 | 229 |
| Manhattan | Garment District | 43750 | 1162157.26 | 229 |

## Insight

Query menghasilkan 20 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=Queens, zone=JFK Airport, total_pickup_trips=141616, total_revenue=11225004.77.
