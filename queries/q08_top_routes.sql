-- Q08
-- Question: Rute pickup zone ke dropoff zone mana yang paling sering terjadi?
SELECT
    pickup_borough,
    pickup_zone,
    dropoff_borough,
    dropoff_zone,
    total_trips,
    total_revenue,
    average_duration
FROM gold.route_performance_summary
ORDER BY total_trips DESC, pickup_zone, dropoff_zone
LIMIT 20;
