-- Overall attrition
SELECT COUNT(*) AS total_employees, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition;

-- Attrition by department
SELECT department, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY department
ORDER BY attrition_rate_pct DESC;

-- Attrition by tenure band
SELECT tenure_band, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition
GROUP BY tenure_band
ORDER BY tenure_band;