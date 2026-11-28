CREATE TABLE dim_department AS
SELECT ROWNUM AS department_id, department_name
FROM (SELECT DISTINCT department AS department_name FROM employee_attrition ORDER BY 1);

CREATE TABLE dim_job_role AS
SELECT ROWNUM AS job_role_id, job_role_name
FROM (SELECT DISTINCT job_role AS job_role_name FROM employee_attrition ORDER BY 1);
