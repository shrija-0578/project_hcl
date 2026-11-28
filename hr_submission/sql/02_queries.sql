-- 1. Overall attrition (expected: 1470 / 237 / 16.12)
SELECT COUNT(*) AS total_employees, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition;

-- 2. By department
SELECT department, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY department
ORDER BY attrition_rate_pct DESC;

-- 3. By tenure band
SELECT tenure_band, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY tenure_band
ORDER BY tenure_band;

-- 4. By salary band
SELECT salary_band, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY salary_band
ORDER BY salary_band;

-- 5. By overtime
SELECT overtime, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY overtime;

-- 6. Job roles ranked by attrition (window function)
SELECT job_role, COUNT(*) AS headcount,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct,
       RANK() OVER (ORDER BY AVG(attrition_flag) DESC) AS rnk
FROM employee_attrition
GROUP BY job_role;

-- 7. Edge case: departments with fewer than 5 employees (expected: no rows)
SELECT department, COUNT(*) AS headcount
FROM employee_attrition
GROUP BY department
HAVING COUNT(*) < 5;
