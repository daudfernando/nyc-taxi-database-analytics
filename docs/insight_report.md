# Insight Report — NYC Taxi Januari 2026

Laporan ini dihasilkan dari output SQL aktual di `query_results/`.

## Q01 — Berapa jumlah total trip valid pada Januari 2026?

Query menghasilkan 1 baris. Baris teratas berdasarkan urutan SQL menunjukkan total_valid_trips=3518147.

Detail: `markdown/q01_total_valid_trips.md`


## Q02 — Berapa total revenue, average revenue, average fare, dan average tip?

Query menghasilkan 1 baris. Baris teratas berdasarkan urutan SQL menunjukkan total_revenue=104393973.66, average_revenue=29.6730, average_fare=21.0834, average_tip=2.6707.

Detail: `markdown/q02_revenue_summary.md`


## Q03 — Tanggal atau jam apa yang memiliki jumlah trip tertinggi?

Query menghasilkan 2 baris. Baris teratas berdasarkan urutan SQL menunjukkan period_type=hour, period_value=18, trip_count=229679.

Detail: `markdown/q03_peak_date_and_hour.md`


## Q04 — Bagaimana perbandingan jumlah trip weekday dan weekend?

Query menghasilkan 2 baris. Baris teratas berdasarkan urutan SQL menunjukkan day_type=Weekday, total_trips=2506874, trip_percentage=71.26.

Detail: `markdown/q04_weekday_vs_weekend.md`


## Q05 — Payment type apa yang paling sering digunakan?

Query menghasilkan 5 baris. Baris teratas berdasarkan urutan SQL menunjukkan payment_type_label=Credit Card, total_trips=2193005, total_revenue=64608900.48, average_fare=19.4185.

Detail: `markdown/q05_payment_type_usage.md`


## Q06 — Borough atau zone pickup mana yang memiliki jumlah trip tertinggi?

Query menghasilkan 20 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_borough=Manhattan, pickup_zone=Upper East Side South, total_pickup_trips=152538.

Detail: `markdown/q06_top_pickup_area.md`


## Q07 — Zone pickup mana yang menghasilkan total revenue tertinggi?

Query menghasilkan 20 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_borough=Queens, pickup_zone=JFK Airport, total_pickup_trips=141616, total_revenue=11225004.77.

Detail: `markdown/q07_top_pickup_zone_revenue.md`


## Q08 — Rute pickup zone ke dropoff zone mana yang paling sering terjadi?

Query menghasilkan 20 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_borough=Manhattan, pickup_zone=Upper East Side South, dropoff_borough=Manhattan, dropoff_zone=Upper East Side North.

Detail: `markdown/q08_top_routes.md`


## Q09 — Berapa jumlah trip, revenue, dan average duration untuk setiap time period?

Query menghasilkan 5 baris. Baris teratas berdasarkan urutan SQL menunjukkan time_period=Afternoon, total_trips=948953, total_revenue=27410128.75, average_duration_minutes=18.5919.

Detail: `markdown/q09_time_period_performance.md`


## Q10 — Data quality issue apa yang paling banyak berdasarkan error_type?

Query menghasilkan 12 baris. Baris teratas berdasarkan urutan SQL menunjukkan severity=warning, error_type=passenger_count_missing, issue_count=1088058, issue_percentage=80.3208.

Detail: `markdown/q10_data_quality_issues.md`


## Q11 — Tanggal mana yang memiliki pola trip tidak wajar dibanding rata-rata?

Query menghasilkan 31 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_date=2026-01-25, total_trips=43558, average_daily_trips=113488.61, z_score=-3.1672.

Detail: `markdown/q11_unusual_date_or_hour.md`


## Q12 — Zone mana yang mempunyai demand dan revenue di atas rata-rata serta jangkauan destination terbesar?

Query menghasilkan 20 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=Queens, zone=JFK Airport, total_pickup_trips=141616, total_revenue=11225004.77.

Detail: `markdown/q12_cte_subquery_advanced_join.md`


## Q13 — Apa top 10 pickup zone berdasarkan revenue?

Query menghasilkan 10 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=Queens, zone=JFK Airport, total_pickup_trips=141616, total_revenue=11225004.77.

Detail: `markdown/q13_top_10_pickup_zone_revenue.md`


## Q14 — Zone mana yang memiliki pickup tinggi tetapi average tip rendah?

Query menghasilkan 3 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=Manhattan, zone=Central Harlem, total_pickup_trips=17022, average_tip=0.8260.

Detail: `markdown/q14_high_pickup_low_tip.md`


## Q15 — Bagaimana revenue setiap hari dibanding rata-rata revenue harian?

Query menghasilkan 31 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_date=2026-01-01, total_revenue=3456522.28, average_daily_revenue=3367547.54, difference_from_average=88974.74.

Detail: `markdown/q15_daily_revenue_vs_average.md`


## Q16 — Trip mana yang memiliki durasi di atas rata-rata durasi zone yang sama?

Query menghasilkan 100 baris. Baris teratas berdasarkan urutan SQL menunjukkan trip_id=599b8b70-78f9-2fe7-653d-9dae98d0ac93, tpep_pickup_datetime=2026-01-09 20:41:45, pickup_borough=Manhattan, pickup_zone=Upper East Side North.

Detail: `markdown/q16_duration_above_zone_average.md`


## Q17 — Pickup borough mana yang kontribusi revenuenya tidak signifikan dibanding borough lain?

Query menghasilkan 8 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=EWR, total_trips=116, total_revenue=12864.43, revenue_contribution_percentage=0.0123.

Detail: `markdown/q17_low_revenue_borough.md`


## Q18 — Bagaimana ranking pickup zone berdasarkan total revenue?

Query menghasilkan 262 baris. Baris teratas berdasarkan urutan SQL menunjukkan revenue_rank=1, borough=Queens, zone=JFK Airport, total_pickup_trips=141616.

Detail: `markdown/q18_zone_revenue_ranking.md`


## Q19 — Bagaimana ranking pickup zone pada setiap borough?

Query menghasilkan 262 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=Bronx, borough_revenue_rank=1, zone=Mott Haven/Port Morris, total_pickup_trips=2607.

Detail: `markdown/q19_zone_ranking_per_borough.md`


## Q20 — Berapa running total revenue per tanggal?

Query menghasilkan 31 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_date=2026-01-01, total_revenue=3456522.28, running_total_revenue=3456522.28.

Detail: `markdown/q20_running_total_revenue.md`


## Q21 — Berapa moving average trip count tujuh hari?

Query menghasilkan 31 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_date=2026-01-01, total_trips=107020, moving_average_7_days=107020.00.

Detail: `markdown/q21_moving_average_7_days.md`


## Q22 — Bagaimana revenue hari ini dibanding hari sebelumnya menggunakan LAG?

Query menghasilkan 31 baris. Baris teratas berdasarkan urutan SQL menunjukkan pickup_date=2026-01-01, total_revenue=3456522.28, previous_day_revenue=, revenue_difference=.

Detail: `markdown/q22_revenue_lag.md`


## Q23 — Apa top tiga pickup zone untuk setiap borough?

Query menghasilkan 18 baris. Baris teratas berdasarkan urutan SQL menunjukkan borough=Bronx, borough_rank=1, zone=Mott Haven/Port Morris, total_pickup_trips=2607.

Detail: `markdown/q23_top_3_zone_per_borough.md`


## Keterbatasan

- Analisis hanya mencakup data sumber Januari 2026.
- Record berseverity `error` dikeluarkan dari Silver cleaned.
- Record berseverity `warning` tetap tersedia dan dapat diaudit.
