-- Fact table (loaded from data/employee_attrition_clean.csv via Oracle APEX Data Workshop)
CREATE TABLE employee_attrition (
  employee_number     NUMBER PRIMARY KEY,
  age                 NUMBER(3),
  age_group           VARCHAR2(10),
  gender              VARCHAR2(10),
  marital_status      VARCHAR2(15),
  department          VARCHAR2(30),
  job_role            VARCHAR2(40),
  job_level           NUMBER(1),
  monthly_income      NUMBER(8),
  salary_band         VARCHAR2(15),
  years_at_company    NUMBER(3),
  tenure_band         VARCHAR2(15),
  years_since_promo   NUMBER(3),
  overtime            VARCHAR2(3),
  job_satisfaction    NUMBER(1),
  work_life_balance   NUMBER(1),
  distance_from_home  NUMBER(3),
  business_travel     VARCHAR2(25),
  attrition           VARCHAR2(3),
  attrition_flag      NUMBER(1)
);
