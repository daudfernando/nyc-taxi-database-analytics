-- Q10
-- Question: Data quality issue apa yang paling banyak berdasarkan error_type?
SELECT
    severity,
    error_type,
    count(*) AS issue_count,
    round(
        count(*) * 100.0 / sum(count(*)) OVER (),
        4
    ) AS issue_percentage
FROM silver.data_quality_issues
GROUP BY severity, error_type
ORDER BY issue_count DESC, severity, error_type;
