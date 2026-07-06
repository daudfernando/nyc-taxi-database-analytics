-- Q11
-- Question: Tanggal mana yang memiliki pola trip tidak wajar dibanding rata-rata?
WITH statistics AS (
    SELECT
        avg(total_trips)::numeric AS average_daily_trips,
        stddev_samp(total_trips)::numeric AS stddev_daily_trips
    FROM gold.daily_trip_summary
)
SELECT
    daily.pickup_date,
    daily.total_trips,
    round(statistics.average_daily_trips, 2) AS average_daily_trips,
    round(
        (
            daily.total_trips - statistics.average_daily_trips
        ) / NULLIF(statistics.stddev_daily_trips, 0),
        4
    ) AS z_score
FROM gold.daily_trip_summary AS daily
CROSS JOIN statistics
ORDER BY abs(
    (
        daily.total_trips - statistics.average_daily_trips
    ) / NULLIF(statistics.stddev_daily_trips, 0)
) DESC, daily.pickup_date;
