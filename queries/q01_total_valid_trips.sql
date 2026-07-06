-- Q01
-- Question: Berapa jumlah total trip valid pada Januari 2026?
SELECT count(*) AS total_valid_trips
FROM silver.taxi_trips_cleaned
WHERE pickup_date >= DATE '2026-01-01'
  AND pickup_date < DATE '2026-02-01'
ORDER BY total_valid_trips DESC;
