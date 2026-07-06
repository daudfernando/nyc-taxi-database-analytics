-- Q09
-- Question: Berapa jumlah trip, revenue, dan average duration untuk setiap time period?
SELECT
    time_period,
    count(*) AS total_trips,
    round(sum(total_amount)::numeric, 2) AS total_revenue,
    round(avg(trip_duration_minutes)::numeric, 4) AS average_duration_minutes
FROM silver.taxi_trips_cleaned
GROUP BY time_period
ORDER BY total_trips DESC, time_period;
