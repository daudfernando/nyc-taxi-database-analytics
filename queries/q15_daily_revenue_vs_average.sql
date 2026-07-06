-- Q15
-- Question: Bagaimana revenue setiap hari dibanding rata-rata revenue harian?
WITH benchmark AS (
    SELECT avg(total_revenue)::numeric AS average_daily_revenue
    FROM gold.daily_trip_summary
)
SELECT
    daily.pickup_date,
    daily.total_revenue,
    round(benchmark.average_daily_revenue, 2) AS average_daily_revenue,
    round(
        daily.total_revenue - benchmark.average_daily_revenue,
        2
    ) AS difference_from_average,
    round(
        (daily.total_revenue / NULLIF(benchmark.average_daily_revenue, 0) - 1)
        * 100,
        4
    ) AS percentage_vs_average
FROM gold.daily_trip_summary AS daily
CROSS JOIN benchmark
ORDER BY daily.pickup_date;
