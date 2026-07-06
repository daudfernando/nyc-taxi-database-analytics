-- Q05
-- Question: Payment type apa yang paling sering digunakan?
SELECT
    payment_type_label,
    total_trips,
    total_revenue,
    average_fare,
    average_tip
FROM gold.payment_behavior_summary
ORDER BY total_trips DESC, payment_type_label;
