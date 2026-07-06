-- Q13
-- Question: Apa top 10 pickup zone berdasarkan revenue?
SELECT
    borough,
    zone,
    total_pickup_trips,
    total_revenue
FROM gold.zone_performance_summary
WHERE total_pickup_trips > 0
ORDER BY total_revenue DESC, borough, zone
LIMIT 10;
