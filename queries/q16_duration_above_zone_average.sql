-- Q16
-- Question: Trip mana yang memiliki durasi di atas rata-rata durasi zone yang sama?
WITH trip_comparison AS (
    SELECT
        trip.trip_id,
        trip.tpep_pickup_datetime,
        trip.pu_location_id,
        zone.borough AS pickup_borough,
        zone.zone AS pickup_zone,
        trip.trip_duration_minutes,
        avg(trip.trip_duration_minutes) OVER (
            PARTITION BY trip.pu_location_id
        ) AS zone_average_duration
    FROM silver.taxi_trips_cleaned AS trip
    JOIN silver.taxi_zones AS zone
      ON zone.location_id = trip.pu_location_id
),
above_average AS (
    SELECT *
    FROM trip_comparison
    WHERE trip_duration_minutes > zone_average_duration
)
SELECT
    trip_id,
    tpep_pickup_datetime,
    pickup_borough,
    pickup_zone,
    round(trip_duration_minutes::numeric, 4) AS trip_duration_minutes,
    round(zone_average_duration::numeric, 4) AS zone_average_duration,
    count(*) OVER () AS total_matching_rows
FROM above_average
ORDER BY
    (trip_duration_minutes - zone_average_duration) DESC,
    trip_id
LIMIT 100;
