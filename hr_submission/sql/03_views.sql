CREATE VIEW v_attrition_by_dept AS
SELECT department, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition GROUP BY department;

CREATE VIEW v_attrition_by_tenure AS
SELECT tenure_band, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition GROUP BY tenure_band;

CREATE VIEW v_attrition_by_salary AS
SELECT salary_band, COUNT(*) AS headcount, SUM(attrition_flag) AS leavers,
       ROUND(100*AVG(attrition_flag),2) AS attrition_rate_pct
FROM employee_attrition GROUP BY salary_band;
