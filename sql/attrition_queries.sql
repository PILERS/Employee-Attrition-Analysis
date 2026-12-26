-- Who is leaving? Each query runs on one table: employees (1 row per employee).

-- name: overall
-- Overall attrition rate
SELECT COUNT(*) AS employees,
       SUM(Attrition = 'Yes') AS leavers,
       ROUND(100.0 * AVG(Attrition = 'Yes'), 1) AS attrition_pct
FROM employees;

-- name: overtime_by_level
-- Does overtime matter at every job level, or only for junior staff?
SELECT JobLevel,
       OverTime,
       COUNT(*) AS employees,
       ROUND(100.0 * AVG(Attrition = 'Yes'), 1) AS attrition_pct
FROM employees
GROUP BY JobLevel, OverTime
ORDER BY JobLevel, OverTime;

-- name: role_ranking
-- Which roles lose the most people, compared with the company average?
WITH role_stats AS (
    SELECT JobRole,
           COUNT(*) AS employees,
           SUM(Attrition = 'Yes') AS leavers,
           100.0 * AVG(Attrition = 'Yes') AS attrition_pct
    FROM employees
    GROUP BY JobRole
)
SELECT RANK() OVER (ORDER BY attrition_pct DESC) AS rank,
       JobRole,
       employees,
       leavers,
       ROUND(attrition_pct, 1) AS attrition_pct,
       ROUND(attrition_pct - (SELECT 100.0 * AVG(Attrition = 'Yes') FROM employees), 1)
           AS points_vs_company
FROM role_stats
ORDER BY rank;

-- name: tenure
-- When do people leave?
SELECT CASE WHEN YearsAtCompany <= 1 THEN '0-1 years'
            WHEN YearsAtCompany <= 4 THEN '2-4 years'
            WHEN YearsAtCompany <= 9 THEN '5-9 years'
            ELSE '10+ years' END AS tenure,
       COUNT(*) AS employees,
       ROUND(100.0 * AVG(Attrition = 'Yes'), 1) AS attrition_pct
FROM employees
GROUP BY tenure
ORDER BY MIN(YearsAtCompany);
