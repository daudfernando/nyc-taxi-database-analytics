# Q18 — Bagaimana ranking pickup zone berdasarkan total revenue?

- SQL: `queries/q18_zone_revenue_ranking.sql`
- Executed at: `2026-07-05T23:25:39.557999+00:00`
- Pipeline run ID: `4`
- Result rows: `262`

## Hasil

| revenue_rank | borough | zone | total_pickup_trips | total_revenue |
| --- | --- | --- | --- | --- |
| 1 | Queens | JFK Airport | 141616 | 11225004.77 |
| 2 | Queens | LaGuardia Airport | 81396 | 5643355.03 |
| 3 | Manhattan | Midtown Center | 139244 | 3715978.23 |
| 4 | Manhattan | Upper East Side South | 152538 | 3295235.36 |
| 5 | Manhattan | Upper East Side North | 145719 | 3276639.50 |
| 6 | Manhattan | Times Sq/Theatre District | 100867 | 2978685.33 |
| 7 | Manhattan | Penn Station/Madison Sq West | 105653 | 2716326.03 |
| 8 | Manhattan | Midtown East | 103688 | 2663266.01 |
| 9 | Manhattan | Lincoln Square East | 104686 | 2442931.96 |
| 10 | Manhattan | East Village | 96406 | 2434242.96 |
| 11 | Manhattan | East Chelsea | 86190 | 2361181.16 |
| 12 | Manhattan | Union Sq | 90078 | 2241825.61 |
| 13 | Manhattan | Murray Hill | 87936 | 2232184.54 |
| 14 | Manhattan | Upper West Side South | 92436 | 2162867.86 |
| 15 | Manhattan | Midtown North | 81609 | 2105142.55 |
| 16 | Manhattan | Clinton East | 78720 | 2012027.20 |
| 17 | Manhattan | West Village | 76149 | 1930364.68 |
| 18 | Manhattan | Lenox Hill West | 82853 | 1855550.09 |
| 19 | Manhattan | Lenox Hill East | 73000 | 1814039.32 |
| 20 | Manhattan | Midtown South | 66047 | 1733435.75 |
| 21 | Manhattan | Gramercy | 67834 | 1659039.02 |
| 22 | Manhattan | West Chelsea/Hudson Yards | 60108 | 1650887.78 |
| 23 | Manhattan | Yorkville West | 70154 | 1619968.33 |
| 24 | Manhattan | Upper West Side North | 68206 | 1608536.39 |
| 25 | Manhattan | TriBeCa/Civic Center | 46670 | 1386098.70 |
| 26 | Manhattan | Sutton Place/Turtle Bay North | 57563 | 1384481.49 |
| 27 | Manhattan | Greenwich Village South | 50470 | 1296735.91 |
| 28 | Manhattan | Yorkville East | 51889 | 1279496.70 |
| 29 | Manhattan | Flatiron | 52023 | 1273205.24 |
| 30 | Manhattan | Lower East Side | 45052 | 1270622.15 |
| 31 | Manhattan | Greenwich Village North | 47321 | 1177198.15 |
| 32 | Manhattan | Garment District | 43750 | 1162157.26 |
| 33 | Manhattan | Kips Bay | 45645 | 1137226.51 |
| 34 | Manhattan | Lincoln Square West | 42062 | 1025683.99 |
| 35 | Manhattan | Little Italy/NoLiTa | 37374 | 1019433.99 |
| 36 | Manhattan | Central Park | 41192 | 978368.85 |
| 37 | Manhattan | UN/Turtle Bay South | 36826 | 977176.73 |
| 38 | Manhattan | Meatpacking/West Village West | 31295 | 876010.72 |
| 39 | Manhattan | Financial District North | 23129 | 766216.64 |
| 40 | Manhattan | East Harlem South | 29146 | 752422.33 |
| 41 | Manhattan | SoHo | 26513 | 730301.69 |
| 42 | Manhattan | Battery Park City | 20505 | 711275.40 |
| 43 | Manhattan | Manhattan Valley | 29367 | 694038.37 |
| 44 | Manhattan | Clinton West | 23376 | 622771.36 |
| 45 | Manhattan | Morningside Heights | 19502 | 527423.02 |
| 46 | Manhattan | World Trade Center | 14269 | 491907.10 |
| 47 | Manhattan | Central Harlem | 17022 | 462652.82 |
| 48 | Manhattan | Hudson Sq | 16236 | 456533.90 |
| 49 | Queens | East Elmhurst | 6934 | 448743.91 |
| 50 | Manhattan | East Harlem North | 15291 | 421089.52 |
| 51 | Manhattan | Alphabet City | 15602 | 416962.92 |
| 52 | Manhattan | Financial District South | 11557 | 410410.36 |
| 53 | Manhattan | Central Harlem North | 13107 | 397493.32 |
| 54 | Manhattan | Two Bridges/Seward Park | 11392 | 340868.97 |
| 55 | Manhattan | Washington Heights South | 9178 | 311776.78 |
| 56 | Queens | Astoria | 9372 | 305310.76 |
| 57 | Brooklyn | Williamsburg (North Side) | 8741 | 297725.98 |
| 58 | Queens | Sunnyside | 7126 | 274824.10 |
| 59 | Manhattan | Bloomingdale | 10753 | 271047.96 |
| 60 | Manhattan | Hamilton Heights | 8151 | 259486.30 |
| 61 | Queens | Long Island City/Hunters Point | 6894 | 256168.14 |
| 62 | Manhattan | Chinatown | 8104 | 251969.37 |
| 63 | Brooklyn | Bushwick South | 6684 | 245636.35 |
| 64 | Manhattan | Stuy Town/Peter Cooper Village | 9109 | 241499.17 |
| 65 | Brooklyn | Crown Heights North | 6727 | 234140.63 |
| 66 | Brooklyn | Williamsburg (South Side) | 6694 | 229648.69 |
| 67 | Manhattan | Seaport | 7040 | 228213.73 |
| 68 | Brooklyn | Greenpoint | 5749 | 198497.82 |
| 69 | Brooklyn | East Williamsburg | 5667 | 196811.55 |
| 70 | Brooklyn | Fort Greene | 5208 | 180204.27 |
| 71 | Queens | South Ozone Park | 3249 | 176732.73 |
| 72 | Brooklyn | Brooklyn Heights | 4628 | 174687.93 |
| 73 | Brooklyn | East New York | 5371 | 174407.29 |
| 74 | Brooklyn | Park Slope | 4439 | 165675.53 |
| 75 | Queens | Jackson Heights | 4615 | 164835.93 |
| 76 | Brooklyn | Stuyvesant Heights | 4484 | 163825.49 |
| 77 | Manhattan | Washington Heights North | 4163 | 150448.66 |
| 78 | Brooklyn | DUMBO/Vinegar Hill | 4143 | 150387.44 |
| 79 | Brooklyn | Flatbush/Ditmas Park | 4001 | 147375.77 |
| 80 | Brooklyn | Bushwick North | 4183 | 146888.22 |
| 81 | Brooklyn | Boerum Hill | 4077 | 145854.04 |
| 82 | Brooklyn | Downtown Brooklyn/MetroTech | 4097 | 145092.75 |
| 83 | Queens | Jamaica | 3994 | 138481.37 |
| 84 | Manhattan | Manhattanville | 4623 | 137701.44 |
| 85 | Brooklyn | Prospect-Lefferts Gardens | 4059 | 136792.06 |
| 86 | Brooklyn | Bedford | 3845 | 132290.74 |
| 87 | Brooklyn | Clinton Hill | 3634 | 129130.95 |
| 88 | Queens | Steinway | 3170 | 128856.93 |
| 89 | Queens | Old Astoria | 3620 | 124587.08 |
| 90 | Unknown | N/A | 4086 | 122686.55 |
| 91 | Queens | Long Island City/Queens Plaza | 3705 | 114810.72 |
| 92 | Queens | Baisley Park | 1901 | 110325.53 |
| 93 | Brooklyn | Canarsie | 3218 | 109597.25 |
| 94 | Queens | Richmond Hill | 2453 | 94994.72 |
| 95 | Brooklyn | Ocean Hill | 2660 | 94637.54 |
| 96 | Queens | Woodside | 2755 | 90755.28 |
| 97 | Brooklyn | Brownsville | 2742 | 87627.24 |
| 98 | Bronx | Mott Haven/Port Morris | 2607 | 83738.49 |
| 99 | Brooklyn | East Flatbush/Remsen Village | 2601 | 83321.10 |
| 100 | Queens | Forest Hills | 2361 | 80522.43 |

_Tabel Markdown menampilkan 100 dari 262 baris._

## Insight

Query menghasilkan 262 baris. Baris teratas berdasarkan urutan SQL menunjukkan revenue_rank=1, borough=Queens, zone=JFK Airport, total_pickup_trips=141616.
