# Employee Attrition Analysis - data cleaning (run in Google Colab / Jupyter)
import pandas as pd

df = pd.read_csv("WA_Fn-UseC_-HR-Employee-Attrition.csv")

# Data-quality checks
print("Shape:", df.shape)
print("Total nulls:", df.isnull().sum().sum())
print("Duplicate rows:", df.duplicated().sum())
print("Duplicate EmployeeNumber:", df['EmployeeNumber'].duplicated().sum())
print("Missing tenure:", df['YearsAtCompany'].isnull().sum())
q1, q3 = df['MonthlyIncome'].quantile([.25, .75]); iqr = q3 - q1
print("Salary outliers:", len(df[(df['MonthlyIncome'] > q3+1.5*iqr) | (df['MonthlyIncome'] < q1-1.5*iqr)]))
print(df['Department'].value_counts())
nun = df.nunique(); print("Constant columns:", list(nun[nun == 1].index))

# Cleaning and feature engineering
df = df.drop(columns=['EmployeeCount', 'Over18', 'StandardHours'])
df['Attrition'] = df['Attrition'].str.strip().str.title()
df['AttritionFlag'] = (df['Attrition'] == 'Yes').astype(int)
df['TenureBand'] = pd.cut(df['YearsAtCompany'], bins=[-1,2,5,10,100],
                          labels=['1. 0-2 yrs','2. 3-5 yrs','3. 6-10 yrs','4. 11+ yrs'])
df['SalaryBand'] = pd.cut(df['MonthlyIncome'], bins=[0,3000,6000,10000,1000000],
                          labels=['1. Up to 3K','2. 3K-6K','3. 6K-10K','4. 10K+'])
df['AgeGroup'] = pd.cut(df['Age'], bins=[17,25,35,45,55,100],
                        labels=['18-25','26-35','36-45','46-55','56+'])
df = df.rename(columns={
    'EmployeeNumber':'employee_number','Age':'age','AgeGroup':'age_group','Gender':'gender',
    'MaritalStatus':'marital_status','Department':'department','JobRole':'job_role',
    'JobLevel':'job_level','MonthlyIncome':'monthly_income','SalaryBand':'salary_band',
    'YearsAtCompany':'years_at_company','TenureBand':'tenure_band',
    'YearsSinceLastPromotion':'years_since_promo','OverTime':'overtime',
    'JobSatisfaction':'job_satisfaction','WorkLifeBalance':'work_life_balance',
    'DistanceFromHome':'distance_from_home','BusinessTravel':'business_travel',
    'Attrition':'attrition','AttritionFlag':'attrition_flag'})
cols = ['employee_number','age','age_group','gender','marital_status','department','job_role',
        'job_level','monthly_income','salary_band','years_at_company','tenure_band',
        'years_since_promo','overtime','job_satisfaction','work_life_balance',
        'distance_from_home','business_travel','attrition','attrition_flag']
df[cols].to_csv("employee_attrition_clean.csv", index=False)

# Python-side results used for reconciliation
print("Overall attrition rate:", round(df['attrition_flag'].mean()*100, 2), "%")
for g in ['department','tenure_band','salary_band','overtime']:
    print(df.groupby(g, observed=True)['attrition_flag'].agg(['count','sum','mean']).round(4))
