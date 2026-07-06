-- Q02
-- Question: Berapa total revenue, average revenue, average fare, dan average tip?
SELECT
    round(sum(total_amount)::numeric, 2) AS total_revenue,
    round(avg(total_amount)::numeric, 4) AS average_revenue,
    round(avg(fare_amount)::numeric, 4) AS average_fare,
    round(avg(COALESCE(tip_amount, 0))::numeric, 4) AS average_tip
FROM silver.taxi_trips_cleaned
ORDER BY total_revenue DESC;
