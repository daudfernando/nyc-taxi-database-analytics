-- Q04
-- Question: Bagaimana perbandingan jumlah trip weekday dan weekend?
SELECT
    CASE WHEN is_weekend THEN 'Weekend' ELSE 'Weekday' END AS day_type,
    count(*) AS total_trips,
    round(
        count(*) * 100.0 / sum(count(*)) OVER (),
        2
    ) AS trip_percentage
FROM silver.taxi_trips_cleaned
GROUP BY is_weekend
ORDER BY total_trips DESC, day_type;
