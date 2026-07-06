-- Q21
-- Question: Berapa moving average trip count tujuh hari?
SELECT
    pickup_date,
    total_trips,
    round(
        avg(total_trips) OVER (
            ORDER BY pickup_date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS moving_average_7_days
FROM gold.daily_trip_summary
ORDER BY pickup_date;
