-- Q03
-- Question: Tanggal atau jam apa yang memiliki jumlah trip tertinggi?
WITH daily AS (
    SELECT pickup_date::text AS period_value, count(*) AS trip_count
    FROM silver.taxi_trips_cleaned
    GROUP BY pickup_date
    ORDER BY trip_count DESC, period_value
    LIMIT 1
),
hourly AS (
    SELECT pickup_hour::text AS period_value, count(*) AS trip_count
    FROM silver.taxi_trips_cleaned
    GROUP BY pickup_hour
    ORDER BY trip_count DESC, period_value
    LIMIT 1
)
SELECT 'date' AS period_type, period_value, trip_count FROM daily
UNION ALL
SELECT 'hour' AS period_type, period_value, trip_count FROM hourly
ORDER BY trip_count DESC, period_type;
