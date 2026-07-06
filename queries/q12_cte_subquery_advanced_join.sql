-- Q12
-- Question: Zone mana yang mempunyai demand dan revenue di atas rata-rata serta jangkauan destination terbesar?
WITH destination_reach AS (
    SELECT
        pu_location_id,
        count(DISTINCT do_location_id) AS distinct_destination_zones
    FROM gold.route_performance_summary
    GROUP BY pu_location_id
),
active_zone AS (
    SELECT *
    FROM gold.zone_performance_summary
    WHERE total_pickup_trips > 0
)
SELECT
    zone.borough,
    zone.zone,
    zone.total_pickup_trips,
    zone.total_revenue,
    reach.distinct_destination_zones
FROM active_zone AS zone
JOIN destination_reach AS reach
  ON reach.pu_location_id = zone.location_id
WHERE zone.total_pickup_trips > (
        SELECT avg(total_pickup_trips) FROM active_zone
    )
  AND zone.total_revenue > (
        SELECT avg(total_revenue) FROM active_zone
    )
ORDER BY
    reach.distinct_destination_zones DESC,
    zone.total_revenue DESC,
    zone.borough,
    zone.zone
LIMIT 20;
