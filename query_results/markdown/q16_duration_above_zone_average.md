# Q16 — Trip mana yang memiliki durasi di atas rata-rata durasi zone yang sama?

- SQL: `queries/q16_duration_above_zone_average.sql`
- Executed at: `2026-07-05T23:25:27.441224+00:00`
- Pipeline run ID: `4`
- Result rows: `100`

## Hasil

| trip_id | tpep_pickup_datetime | pickup_borough | pickup_zone | trip_duration_minutes | zone_average_duration | total_matching_rows |
| --- | --- | --- | --- | --- | --- | --- |
| 599b8b70-78f9-2fe7-653d-9dae98d0ac93 | 2026-01-09 20:41:45 | Manhattan | Upper East Side North | 5293.3333 | 13.0213 | 1352296 |
| 4f9c503e-5117-e746-f02e-0c29da4330bc | 2026-01-23 22:38:23 | Queens | JFK Airport | 5154.5833 | 38.6237 | 1352296 |
| 18fd16b8-43c1-cd0f-cc16-6205a425f9e6 | 2026-01-21 09:04:19 | Queens | JFK Airport | 4306.2667 | 38.6237 | 1352296 |
| a9471224-1b92-4e3e-81f9-1ead9f4855c3 | 2026-01-25 00:43:10 | Manhattan | East Village | 3525.7000 | 14.2693 | 1352296 |
| 54b1be5e-cf22-32be-48a2-7b53541efab0 | 2026-01-24 09:28:41 | Queens | JFK Airport | 3023.1000 | 38.6237 | 1352296 |
| 698396d6-278f-3d45-e6f8-8aca6b3e06ad | 2026-01-25 08:03:43 | Queens | JFK Airport | 2839.4500 | 38.6237 | 1352296 |
| ee4cc206-7f6a-0361-a6c5-20f1180ec180 | 2026-01-16 17:38:32 | Manhattan | UN/Turtle Bay South | 2681.7167 | 15.4245 | 1352296 |
| dcb57e33-c93d-99ba-77b2-8b09077ede11 | 2026-01-17 10:04:24 | N/A | Outside of NYC | 2550.0167 | 23.9951 | 1352296 |
| e9c4b474-48f9-d82e-5f1e-5fe8da24bfc0 | 2026-01-29 18:34:08 | Manhattan | Upper East Side South | 2466.3833 | 12.2801 | 1352296 |
| 0170ed53-2b1f-0a9d-d4ec-b647b4981901 | 2026-01-02 15:13:47 | Manhattan | Times Sq/Theatre District | 2344.7167 | 16.1881 | 1352296 |
| 6287e49f-89ff-57aa-6bfd-ad00cc8159d4 | 2026-01-04 23:39:20 | Queens | JFK Airport | 2186.2500 | 38.6237 | 1352296 |
| 62f1d199-546e-66c3-89c9-c4f545af3407 | 2026-01-11 01:54:08 | Manhattan | West Village | 2129.3167 | 14.2626 | 1352296 |
| 30351730-42e2-f7b9-d8c5-75412d5f6924 | 2026-01-12 22:54:34 | Queens | LaGuardia Airport | 2133.9667 | 28.8295 | 1352296 |
| ffc01b48-f322-588c-5bb4-f48a30e6779b | 2026-01-31 01:52:10 | Manhattan | Lower East Side | 1898.8333 | 15.4808 | 1352296 |
| a4df2892-3589-49b4-2677-af406d807481 | 2026-01-12 07:46:12 | Manhattan | Seaport | 1777.2667 | 19.5335 | 1352296 |
| 1ab5af5c-cb2d-2630-5134-8c67c7fa8560 | 2026-01-25 00:50:39 | Manhattan | West Chelsea/Hudson Yards | 1755.1000 | 15.6164 | 1352296 |
| 96f71674-34e4-69a6-506b-b403ad0b6431 | 2026-01-01 14:55:33 | Manhattan | Times Sq/Theatre District | 1692.9333 | 16.1881 | 1352296 |
| 151374e3-36c3-b4a8-44b7-0e6838aac000 | 2026-01-19 09:09:30 | Manhattan | Garment District | 1649.7667 | 15.8667 | 1352296 |
| 59a447f9-146e-a425-9568-18a7aef139c8 | 2026-01-21 14:58:35 | Queens | LaGuardia Airport | 1634.5167 | 28.8295 | 1352296 |
| 1defcca0-14e3-31c3-8c77-4a75c87525ee | 2026-01-18 20:52:25 | Manhattan | Midtown Center | 1528.2167 | 15.3378 | 1352296 |
| 51ac01aa-ed06-ea01-9c66-461e84849561 | 2026-01-30 20:03:32 | Brooklyn | Homecrest | 1542.4333 | 40.5864 | 1352296 |
| 879a5a3b-dd26-384d-8219-3dba2434c217 | 2026-01-17 16:22:00 | Manhattan | East Chelsea | 1494.6500 | 16.4907 | 1352296 |
| 132bb294-85eb-d73b-ed1e-91d7d4ec0632 | 2026-01-25 13:37:39 | N/A | Outside of NYC | 1478.2167 | 23.9951 | 1352296 |
| 7f86b703-5d52-2285-f1d4-a0032ed453e3 | 2026-01-27 17:39:48 | Manhattan | Upper East Side South | 1439.5500 | 12.2801 | 1352296 |
| 6f42096e-d24c-2ab3-b7b0-bc1c548f4151 | 2026-01-22 17:34:25 | Manhattan | Upper East Side North | 1439.4833 | 13.0213 | 1352296 |
| 7c053c86-9491-3b59-17c5-a2eadfcb5cf8 | 2026-01-31 23:37:24 | Manhattan | Upper East Side South | 1438.1167 | 12.2801 | 1352296 |
| 54e7a062-1f70-044d-2106-7ccd941cd8af | 2026-01-11 12:04:14 | Manhattan | Lenox Hill West | 1438.7833 | 12.9688 | 1352296 |
| 6f9b7f41-0d55-f619-41c9-839ce42ef32d | 2026-01-01 00:53:05 | Manhattan | Lincoln Square East | 1438.9667 | 13.2821 | 1352296 |
| 80de2b07-7e93-097f-0078-4c0b3fb5c4db | 2026-01-14 08:36:51 | Manhattan | Upper East Side South | 1437.8000 | 12.2801 | 1352296 |
| 7ef44fc2-2e1c-01e6-90f2-241351439f97 | 2026-01-11 11:27:24 | Manhattan | Upper West Side South | 1438.6833 | 13.3276 | 1352296 |
| df8dd272-4589-e2dc-4f30-a04c63599839 | 2026-01-12 17:51:39 | Manhattan | Upper East Side South | 1437.6333 | 12.2801 | 1352296 |
| d7ff0e4b-0b79-39b5-ffe5-9a9f615c5ded | 2026-01-17 11:31:46 | Manhattan | Upper West Side South | 1438.6667 | 13.3276 | 1352296 |
| 5f11d5c3-d848-1087-6607-66e5732bcd0f | 2026-01-23 22:40:50 | Manhattan | Lenox Hill West | 1438.1667 | 12.9688 | 1352296 |
| 23783227-7666-88e2-4eaf-071ea2d39f37 | 2026-01-15 22:18:36 | Manhattan | Lincoln Square East | 1438.3500 | 13.2821 | 1352296 |
| 09c3c495-a594-9f0b-12c8-1cc5c0baea5a | 2026-01-18 13:16:09 | Manhattan | Upper West Side South | 1438.3833 | 13.3276 | 1352296 |
| 8a8a9a6d-ce44-7e9b-f08a-f666a4868ba2 | 2026-01-22 19:32:52 | Manhattan | West Village | 1439.2333 | 14.2626 | 1352296 |
| 27e575df-f80c-e3cc-4d2b-124a36360dfd | 2026-01-30 22:51:42 | Manhattan | Gramercy | 1439.3500 | 14.4739 | 1352296 |
| a31362a3-5c6e-9e66-c7e6-143ac7d211db | 2026-01-24 09:42:00 | Manhattan | Upper West Side South | 1438.1000 | 13.3276 | 1352296 |
| 291e8ef0-fe51-2a43-b978-e12df8fcfbe0 | 2026-01-31 10:18:05 | Manhattan | Yorkville East | 1438.5333 | 13.7802 | 1352296 |
| fa4f2af2-c5f4-6d4c-5bd1-b622b26fb841 | 2026-01-27 20:40:53 | Manhattan | East Village | 1439.0167 | 14.2693 | 1352296 |
| ccab3f83-555e-293d-3d84-d9a771c1bd0c | 2026-01-09 15:45:13 | Manhattan | Midtown East | 1439.4167 | 14.7310 | 1352296 |
| 724fd3bd-3fa9-8d09-f728-806ced4db491 | 2026-01-27 19:44:17 | Manhattan | Clinton East | 1438.9833 | 14.3068 | 1352296 |
| 772ec9c6-f4ff-ee46-109e-9909386dd37c | 2026-01-25 19:38:23 | Manhattan | Midtown North | 1438.9667 | 14.4667 | 1352296 |
| a77b3bd4-a05f-c6c7-51fb-1568cf12d5ad | 2026-01-29 15:00:08 | Manhattan | Sutton Place/Turtle Bay North | 1438.3333 | 13.9576 | 1352296 |
| 537d2165-ebcf-5691-0b5e-d502d5a653e9 | 2026-01-01 00:50:20 | Manhattan | East Village | 1438.5667 | 14.2693 | 1352296 |
| f700504a-8d14-226a-1eb7-37ed8981125f | 2026-01-23 15:15:09 | Manhattan | Midtown East | 1438.9667 | 14.7310 | 1352296 |
| 379f9e4e-fd1f-5ca9-acbf-353778e08202 | 2026-01-09 11:37:04 | Manhattan | Upper East Side South | 1436.3667 | 12.2801 | 1352296 |
| 04619fc0-0347-3162-c7c6-d55b51713187 | 2026-01-10 20:34:29 | Manhattan | Midtown South | 1438.9667 | 14.8820 | 1352296 |
| e2d9a9b7-5354-a986-92a1-ec18f2aaeb98 | 2026-01-30 16:20:43 | Manhattan | Clinton East | 1438.2167 | 14.3068 | 1352296 |
| f9ae2a28-7d0f-1038-0c03-921f944e09d9 | 2026-01-22 08:48:25 | Manhattan | Midtown East | 1438.5833 | 14.7310 | 1352296 |
| 39e337fb-66a3-4570-841c-72a38c802e1c | 2026-01-05 09:42:28 | Manhattan | Greenwich Village South | 1438.1000 | 14.2638 | 1352296 |
| ee8deb88-bb78-9471-85d0-503a8366bad3 | 2026-01-31 23:06:29 | Manhattan | Upper West Side North | 1437.5667 | 13.8502 | 1352296 |
| f30aa0d1-5f8b-2dab-abc1-00e44fe7ed2f | 2026-01-23 09:06:36 | Manhattan | Midtown East | 1438.3500 | 14.7310 | 1352296 |
| df8377a5-b0d3-a9d6-0d7f-42da0b4d1b2e | 2026-01-27 18:32:05 | Manhattan | Flatiron | 1437.6833 | 14.0900 | 1352296 |
| d2a60e21-4f8c-e72f-b092-84f263bcd58c | 2026-01-21 22:17:36 | Manhattan | Greenwich Village North | 1438.0333 | 14.5201 | 1352296 |
| 3c7d9214-8e29-2db5-faf2-ecd31be5980c | 2026-01-21 16:29:40 | Manhattan | Upper West Side South | 1436.7833 | 13.3276 | 1352296 |
| c7dc9cce-5cbe-4bae-3ee3-843ccc9b94bc | 2026-01-22 16:07:25 | Manhattan | Upper West Side North | 1437.2500 | 13.8502 | 1352296 |
| 5b6810c0-44df-d8f7-07ac-d5288709fed5 | 2026-01-13 22:07:53 | Manhattan | Alphabet City | 1439.3500 | 16.0999 | 1352296 |
| e2698f0e-45cf-291c-bdd1-e7a2231f3d0e | 2026-01-27 17:24:28 | Manhattan | Upper West Side South | 1436.5500 | 13.3276 | 1352296 |
| de857fb2-fe54-5405-a937-bf66c9820636 | 2026-01-18 13:40:57 | Manhattan | Penn Station/Madison Sq West | 1439.1333 | 15.9534 | 1352296 |
| c6694efd-1b6f-cf90-b859-2945ddfc154e | 2026-01-23 08:08:23 | Manhattan | Upper East Side North | 1436.2000 | 13.0213 | 1352296 |
| c20ff5f2-4460-eb17-c8f6-89a238eb8194 | 2026-01-29 14:19:27 | Manhattan | Upper West Side South | 1436.4333 | 13.3276 | 1352296 |
| 291230a4-46b9-aedc-e8b9-4774d5c42d14 | 2026-01-18 23:35:42 | Manhattan | Little Italy/NoLiTa | 1438.8000 | 15.7104 | 1352296 |
| 771d1e10-0542-6395-8339-e29d68cad2c2 | 2026-01-23 20:07:38 | Manhattan | East Village | 1437.3500 | 14.2693 | 1352296 |
| fed67ac6-17ac-6502-2326-300264a947af | 2026-01-19 19:44:38 | Manhattan | Penn Station/Madison Sq West | 1438.9833 | 15.9534 | 1352296 |
| 2ed49239-3a26-5f34-ed66-b88148721ebe | 2026-01-02 14:46:00 | Manhattan | Murray Hill | 1437.9833 | 15.0021 | 1352296 |
| 26db3d23-8e72-d05f-a371-383a61e47d0b | 2026-01-05 21:05:48 | Manhattan | Upper East Side North | 1435.9667 | 13.0213 | 1352296 |
| dc222c46-c245-5953-f248-93dc19e09b70 | 2026-01-21 16:23:51 | Manhattan | Midtown Center | 1438.2333 | 15.3378 | 1352296 |
| c3d9e4b9-1228-c07c-8062-0fd37e99a5b9 | 2026-01-20 16:16:32 | Manhattan | Midtown Center | 1438.2000 | 15.3378 | 1352296 |
| 4da18ee6-14bb-e3d7-d19c-503c434862b1 | 2026-01-22 08:19:10 | Manhattan | Upper West Side North | 1436.6833 | 13.8502 | 1352296 |
| 59f64a23-573d-82f7-ab6c-394eef060d8c | 2026-01-03 15:12:28 | Manhattan | Lenox Hill West | 1435.7500 | 12.9688 | 1352296 |
| 4a996831-ba32-d23a-9097-2f8f7c251945 | 2026-01-11 17:11:46 | Manhattan | Midtown North | 1437.1333 | 14.4667 | 1352296 |
| 3fc41d3a-39a5-f3e5-d72f-de755348882e | 2026-01-13 17:24:59 | Manhattan | Clinton East | 1436.9500 | 14.3068 | 1352296 |
| e360e6cb-430e-92ae-f1b9-e3ed43cf85d2 | 2026-01-30 10:47:51 | Manhattan | Murray Hill | 1437.6167 | 15.0021 | 1352296 |
| f1b795dd-6a75-8588-f596-e4edf7880ee5 | 2026-01-21 17:51:33 | Manhattan | Midtown South | 1437.4833 | 14.8820 | 1352296 |
| b526f9d9-d237-c111-b50d-f0971b97211d | 2026-01-05 19:06:54 | Manhattan | Gramercy | 1437.0500 | 14.4739 | 1352296 |
| 80bc6169-031a-2232-28ac-b6967dbca0bb | 2026-01-28 15:01:39 | Manhattan | Lenox Hill West | 1435.4667 | 12.9688 | 1352296 |
| 06289b80-ec58-7b89-ba5c-ff1dbcd899bb | 2026-01-21 20:19:35 | Manhattan | Upper West Side North | 1436.3000 | 13.8502 | 1352296 |
| bad201a0-9823-e580-725f-131ab734a7c5 | 2026-01-01 14:58:48 | Manhattan | Midtown South | 1437.3000 | 14.8820 | 1352296 |
| cb5f9448-64c3-4634-be08-f0b72b23299c | 2026-01-05 16:10:12 | Manhattan | West Chelsea/Hudson Yards | 1438.0000 | 15.6164 | 1352296 |
| b6ff5060-dc76-5322-ec90-bd3737b3fd67 | 2026-01-10 00:47:53 | Manhattan | Greenwich Village North | 1436.8667 | 14.5201 | 1352296 |
| ae18ac42-6f54-4250-fb1c-9ca5a5755cd3 | 2026-01-10 13:05:19 | Manhattan | Central Park | 1436.5667 | 14.3032 | 1352296 |
| 36b8bf17-853e-a5ca-e89e-50032826008d | 2026-01-27 17:19:20 | Manhattan | Midtown Center | 1437.5667 | 15.3378 | 1352296 |
| 01d836a3-9147-c42d-b1fc-ea5dbb244561 | 2026-01-27 17:13:39 | Manhattan | West Chelsea/Hudson Yards | 1437.7833 | 15.6164 | 1352296 |
| 3fc54063-48ce-9942-64cb-d7007270d753 | 2026-01-30 18:06:27 | Manhattan | Little Italy/NoLiTa | 1437.8000 | 15.7104 | 1352296 |
| dad8aebd-4a16-7f53-68ed-71415c70e667 | 2026-01-30 18:00:08 | Manhattan | Clinton East | 1436.2667 | 14.3068 | 1352296 |
| 8857c9cb-49ed-ce78-6052-c6517dc42a79 | 2026-01-12 11:11:04 | Manhattan | East Chelsea | 1438.4167 | 16.4907 | 1352296 |
| a478c63c-c036-660c-c27e-33b36c49c440 | 2026-01-12 15:52:07 | Manhattan | Upper East Side North | 1434.9167 | 13.0213 | 1352296 |
| 442e6421-cb6f-4840-3250-80f3f53b1ba8 | 2026-01-11 12:56:34 | Manhattan | East Chelsea | 1438.3500 | 16.4907 | 1352296 |
| 8e56a408-d114-78a0-bb14-086cca2956ba | 2026-01-27 12:16:55 | Manhattan | Lenox Hill East | 1437.2833 | 15.5962 | 1352296 |
| f922cc8c-03da-3466-a2aa-34711104472b | 2026-01-10 13:10:09 | Manhattan | East Chelsea | 1438.1500 | 16.4907 | 1352296 |
| 974b8295-45c7-36ab-3348-68ccaaab8177 | 2026-01-24 13:54:25 | Manhattan | Murray Hill | 1436.6000 | 15.0021 | 1352296 |
| b08ca93a-363e-8351-3c11-b03fcb110b0d | 2026-01-22 18:05:27 | Manhattan | Manhattan Valley | 1436.3167 | 14.7232 | 1352296 |
| c3d43fe5-4bf7-1617-00ae-2898637aeb64 | 2026-01-10 21:35:41 | Queens | Maspeth | 1443.2000 | 21.6708 | 1352296 |
| bf98afba-8e08-a814-5800-4940dc2ae258 | 2026-01-30 14:45:49 | Manhattan | Garment District | 1437.3833 | 15.8667 | 1352296 |
| 48ac2994-991a-0fe2-2ebe-08f3b83591fb | 2026-01-27 18:59:02 | Manhattan | East Chelsea | 1438.0000 | 16.4907 | 1352296 |
| daeb1cbd-efe5-ecf5-dacc-00aacec0c9d5 | 2026-01-24 23:31:11 | Manhattan | West Village | 1435.7333 | 14.2626 | 1352296 |
| 0c306a2d-1d25-56fc-5cd5-07d0dbceec63 | 2026-01-17 12:39:15 | Manhattan | Hudson Sq | 1437.7167 | 16.3462 | 1352296 |
| abb12eb7-f807-cdaf-22ca-ab00d72ae5f8 | 2026-01-29 20:15:53 | Manhattan | Kips Bay | 1437.0500 | 15.7175 | 1352296 |
| 4fc7a87b-f5cb-9f38-10c8-bddd4795c07e | 2026-01-18 10:10:39 | Manhattan | Central Park | 1435.6333 | 14.3032 | 1352296 |

## Insight

Query menghasilkan 100 baris. Baris teratas berdasarkan urutan SQL menunjukkan trip_id=599b8b70-78f9-2fe7-653d-9dae98d0ac93, tpep_pickup_datetime=2026-01-09 20:41:45, pickup_borough=Manhattan, pickup_zone=Upper East Side North.
