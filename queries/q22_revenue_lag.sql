-- Q22
-- Question: Bagaimana revenue hari ini dibanding hari sebelumnya menggunakan LAG?
WITH daily_lag AS (
    SELECT
        pickup_date,
        total_revenue,
        lag(total_revenue) OVER (
            ORDER BY pickup_date
        ) AS previous_day_revenue
    FROM gold.daily_trip_summary
)
SELECT
    pickup_date,
    total_revenue,
    previous_day_revenue,
    total_revenue - previous_day_revenue AS revenue_difference,
    round(
        (
            total_revenue / NULLIF(previous_day_revenue, 0) - 1
        ) * 100,
        4
    ) AS revenue_change_percentage
FROM daily_lag
ORDER BY pickup_date;
