-- Q14
-- Question: Zone mana yang memiliki pickup tinggi tetapi average tip rendah?
WITH benchmark AS (
    SELECT
        avg(total_pickup_trips)::numeric AS average_pickup_trips,
        avg(average_tip)::numeric AS average_zone_tip
    FROM gold.zone_performance_summary
    WHERE total_pickup_trips > 0
)
SELECT
    zone.borough,
    zone.zone,
    zone.total_pickup_trips,
    zone.average_tip,
    round(benchmark.average_pickup_trips, 2) AS pickup_benchmark,
    round(benchmark.average_zone_tip, 4) AS tip_benchmark
FROM gold.zone_performance_summary AS zone
CROSS JOIN benchmark
WHERE zone.total_pickup_trips > benchmark.average_pickup_trips
  AND zone.average_tip < benchmark.average_zone_tip
ORDER BY zone.total_pickup_trips DESC, zone.borough, zone.zone
LIMIT 20;
