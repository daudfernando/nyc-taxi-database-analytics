-- Q07
-- Question: Zone pickup mana yang menghasilkan total revenue tertinggi?
SELECT
    borough AS pickup_borough,
    zone AS pickup_zone,
    total_pickup_trips,
    total_revenue
FROM gold.zone_performance_summary
WHERE total_pickup_trips > 0
ORDER BY total_revenue DESC, pickup_borough, pickup_zone
LIMIT 20;
