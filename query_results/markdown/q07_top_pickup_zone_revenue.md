# Q07 — Zone pickup mana yang menghasilkan total revenue tertinggi?

- SQL: `queries/q07_top_pickup_zone_revenue.sql`
- Executed at: `2026-07-05T23:25:26.509880+00:00`
- Pipeline run ID: `4`
- Result rows: `20`

## Hasil

| pickup_borough | pickup_zone | total_pickup_trips | total_revenue |
| --- | --- | --- | --- |
| Queens | JFK Airport | 141616 | 11225004.77 |
| Queens | LaGuardia Airport | 81396 | 5643355.03 |
| Manhattan | Midtown Center | 139244 | 3715978.23 |
| Manhattan | Upper East Side South | 152538 | 3295235.36 |
| Manhattan | Upper East Side North | 145719 | 3276639.50 |
| Manhattan | Times Sq/Theatre District | 100867 | 2978685.33 |
| Manhattan | Penn Station/Madison Sq West | 105653 | 2716326.03 |
| Manhattan | Midtown East | 103688 | 2663266.01 |
| Manhattan | Lincoln Square East | 104686 | 2442931.96 |
| Manhattan | East Village | 96406 | 2434242.96 |
| Manhattan | East Chelsea | 86190 | 2361181.16 |
| Manhattan | Union Sq | 90078 | 2241825.61 |
| Manhattan | Murray Hill | 87936 | 2232184.54 |
| Manhattan | Upper West Side South | 92436 | 2162867.86 |
| Manhattan | Midtown North | 81609 | 2105142.55 |
| Manhattan | Clinton East | 78720 | 2012027.20 |
| Manhattan | West Village | 76149 | 1930364.68 |
| Manhattan | Lenox Hill West | 82853 | 1855550.09 |
| Manhattan | Lenox Hill East | 73000 | 1814039.32 |
| Manhattan | Midtown South | 66047 | 1733435.75 |

## Insight

Query menghasilkan 20 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_borough=Queens, pickup_zone=JFK Airport, total_pickup_trips=141616, total_revenue=11225004.77.
