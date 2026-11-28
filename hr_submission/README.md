# Employee Attrition Analysis

## Problem Statement
The company wants to understand which departments, tenure groups and salary bands have the highest employee attrition, and which factors drive it, so HR can plan targeted retention actions.

## Dataset
IBM HR Analytics Employee Attrition & Performance (Kaggle) - 1,470 employees, 35 columns.

## Tools Used
- **Python (pandas, Google Colab)** - data checks, cleaning, feature engineering
- **Oracle SQL (Oracle APEX)** - tables, analysis queries, window function, views
- **Power BI Desktop** - interactive dashboard

## Folder Structure
```
data/      raw and cleaned CSV
python/    cleaning script / notebook
sql/       00_ddl, 01_dimensions, 02_queries, 03_views
powerbi/   hr_attrition_dashboard.pbix
docs/      project report, star-schema diagram, screenshots
```

## KPIs
Total Employees, Attrition Count, Attrition Rate, Average Monthly Income, Average Tenure.

## Key Insights
1. Overtime employees leave at 30.53% vs 10.44% for non-overtime.
2. Attrition falls with tenure: 29.82% (0-2 yrs) down to 8.13% (11+ yrs).
3. Lowest salary band (up to 3K) leaves at 28.61% vs 8.90% for 10K+.
4. Sales (20.63%) and HR (19.05%) have higher attrition than R&D (13.84%).

## How to Run
1. Run `python/cleaning_script.py` on the Kaggle CSV to produce `employee_attrition_clean.csv`.
2. In Oracle APEX, load the clean CSV into table `EMPLOYEE_ATTRITION`, then run `sql/01` to `sql/03`.
3. Open `powerbi/hr_attrition_dashboard.pbix` in Power BI Desktop.

## Verification
Overall and group-level attrition rates match across Python and Oracle SQL (see `docs/Project_Report.docx`).

## Demo Video
<add link here>
