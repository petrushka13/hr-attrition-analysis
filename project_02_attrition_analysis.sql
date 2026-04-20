-- Project 02
-- Employee Attrition Analysis
-- Main table: hr_attrition_cleaned

SELECT *
FROM hr_attrition_cleaned
LIMIT 5;

SELECT
    Attrition,
    COUNT(*) AS employee_count
FROM hr_attrition_cleaned
GROUP BY Attrition
ORDER BY employee_count DESC;

SELECT
    Department,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Flag) * 100, 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY Department
ORDER BY attrition_rate DESC;

SELECT
    OverTime,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Flag) * 100, 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY OverTime
ORDER BY attrition_rate DESC;

SELECT
    JobRole,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Flag) * 100, 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY JobRole
ORDER BY attrition_rate DESC;

SELECT
    IncomeBand,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Flag) * 100, 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY IncomeBand
ORDER BY attrition_rate DESC;

SELECT
    YearsBand,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Flag) * 100, 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY YearsBand
ORDER BY attrition_rate DESC;

SELECT
    Gender,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Flag) * 100, 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY Gender
ORDER BY attrition_rate DESC;

SELECT
    MaritalStatus,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Flag) * 100, 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY MaritalStatus
ORDER BY attrition_rate DESC;

SELECT
    BusinessTravel,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Flag) * 100, 2) AS attrition_rate
FROM hr_attrition_cleaned
GROUP BY BusinessTravel
ORDER BY attrition_rate DESC;

SELECT
    Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income,
    ROUND(AVG(YearsAtCompany), 2) AS avg_years_at_company,
    ROUND(AVG(Age), 2) AS avg_age
FROM hr_attrition_cleaned
GROUP BY Attrition;