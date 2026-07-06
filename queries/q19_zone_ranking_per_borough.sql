-- Q19
-- Question: Bagaimana ranking pickup zone pada setiap borough?
SELECT
    borough,
    dense_rank() OVER (
        PARTITION BY borough
        ORDER BY total_revenue DESC
    ) AS borough_revenue_rank,
    zone,
    total_pickup_trips,
    total_revenue
FROM gold.zone_performance_summary
WHERE total_pickup_trips > 0
ORDER BY borough, borough_revenue_rank, zone;
