WITH cohort AS (
    SELECT CASE WHEN view_position IN ('AP', 'PA') THEN view_position END AS comparison_group
    FROM llm.hospital
)
SELECT comparison_group, COUNT(*) AS n_records
FROM cohort
WHERE comparison_group IS NOT NULL
GROUP BY comparison_group
ORDER BY comparison_group
