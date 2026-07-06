-- Q20
-- Question: Berapa running total revenue per tanggal?
SELECT
    pickup_date,
    total_revenue,
    sum(total_revenue) OVER (
        ORDER BY pickup_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_revenue
FROM gold.daily_trip_summary
ORDER BY pickup_date;
