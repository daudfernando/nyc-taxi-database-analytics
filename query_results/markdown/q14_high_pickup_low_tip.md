# Q14 — Zone mana yang memiliki pickup tinggi tetapi average tip rendah?

- SQL: `queries/q14_high_pickup_low_tip.sql`
- Executed at: `2026-07-05T23:25:27.398447+00:00`
- Pipeline run ID: `4`
- Result rows: `3`

## Hasil

| borough | zone | total_pickup_trips | average_tip | pickup_benchmark | tip_benchmark |
| --- | --- | --- | --- | --- | --- |
| Manhattan | Central Harlem | 17022 | 0.8260 | 13428.04 | 1.1863 |
| Manhattan | Alphabet City | 15602 | 0.8442 | 13428.04 | 1.1863 |
| Manhattan | East Harlem North | 15291 | 0.6789 | 13428.04 | 1.1863 |

## Insight

Query menghasilkan 3 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=Manhattan, zone=Central Harlem, total_pickup_trips=17022, average_tip=0.8260.
