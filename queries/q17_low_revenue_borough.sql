-- Q17
-- Question: Pickup borough mana yang kontribusi revenuenya tidak signifikan dibanding borough lain?
WITH borough_revenue AS (
    SELECT
        borough,
        sum(total_pickup_trips) AS total_trips,
        sum(total_revenue) AS total_revenue
    FROM gold.zone_performance_summary
    GROUP BY borough
),
benchmark AS (
    SELECT
        avg(total_revenue)::numeric AS average_borough_revenue,
        sum(total_revenue)::numeric AS all_borough_revenue
    FROM borough_revenue
)
SELECT
    borough.borough,
    borough.total_trips,
    round(borough.total_revenue, 2) AS total_revenue,
    round(
        borough.total_revenue * 100.0
        / NULLIF(benchmark.all_borough_revenue, 0),
        4
    ) AS revenue_contribution_percentage,
    borough.total_revenue < benchmark.average_borough_revenue
        AS below_borough_average
FROM borough_revenue AS borough
CROSS JOIN benchmark
ORDER BY total_revenue, borough.borough;
