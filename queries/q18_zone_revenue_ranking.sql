-- Q18
-- Question: Bagaimana ranking pickup zone berdasarkan total revenue?
SELECT
    dense_rank() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank,
    borough,
    zone,
    total_pickup_trips,
    total_revenue
FROM gold.zone_performance_summary
WHERE total_pickup_trips > 0
ORDER BY revenue_rank, borough, zone;
