# Q23 — Apa top tiga pickup zone untuk setiap borough?

- SQL: `queries/q23_top_3_zone_per_borough.sql`
- Executed at: `2026-07-05T23:25:39.662466+00:00`
- Pipeline run ID: `4`
- Result rows: `18`

## Hasil

| borough | borough_rank | zone | total_pickup_trips | total_revenue |
| --- | --- | --- | --- | --- |
| Bronx | 1 | Mott Haven/Port Morris | 2607 | 83738.49 |
| Bronx | 2 | Co-Op City | 1449 | 62968.57 |
| Bronx | 3 | East Concourse/Concourse Village | 1767 | 58695.27 |
| Brooklyn | 1 | Williamsburg (North Side) | 8741 | 297725.98 |
| Brooklyn | 2 | Bushwick South | 6684 | 245636.35 |
| Brooklyn | 3 | Crown Heights North | 6727 | 234140.63 |
| EWR | 1 | Newark Airport | 116 | 12864.43 |
| Manhattan | 1 | Midtown Center | 139244 | 3715978.23 |
| Manhattan | 2 | Upper East Side South | 152538 | 3295235.36 |
| Manhattan | 3 | Upper East Side North | 145719 | 3276639.50 |
| N/A | 1 | Outside of NYC | 693 | 59703.87 |
| Queens | 1 | JFK Airport | 141616 | 11225004.77 |
| Queens | 2 | LaGuardia Airport | 81396 | 5643355.03 |
| Queens | 3 | East Elmhurst | 6934 | 448743.91 |
| Staten Island | 1 | Stapleton | 71 | 3768.31 |
| Staten Island | 2 | South Beach/Dongan Hills | 62 | 3225.06 |
| Staten Island | 3 | Arrochar/Fort Wadsworth | 87 | 3008.63 |
| Unknown | 1 | N/A | 4086 | 122686.55 |

## Insight

Query menghasilkan 18 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=Bronx, borough_rank=1, zone=Mott Haven/Port Morris, total_pickup_trips=2607.
