-- Q23
-- Question: Apa top tiga pickup zone untuk setiap borough?
WITH ranked_zone AS (
    SELECT
        borough,
        zone,
        total_pickup_trips,
        total_revenue,
        dense_rank() OVER (
            PARTITION BY borough
            ORDER BY total_revenue DESC
        ) AS borough_rank
    FROM gold.zone_performance_summary
    WHERE total_pickup_trips > 0
)
SELECT
    borough,
    borough_rank,
    zone,
    total_pickup_trips,
    total_revenue
FROM ranked_zone
WHERE borough_rank <= 3
ORDER BY borough, borough_rank, zone;
