create database customer_project;
SELECT *
FROM customer_churn
LIMIT 10;

SELECT COUNT(*) AS Total_Customers
FROM customer_churn;

SELECT
COUNT(*) AS Total_Customers,
SUM(Churn) AS Churned_Customers,
ROUND(SUM(Churn)*100.0/COUNT(*),2) AS Churn_Rate
FROM customer_churn;


SELECT
Contract,
COUNT(*) AS Customers,
SUM(Churn) AS Churned
FROM customer_churn
GROUP BY Contract
ORDER BY Churned DESC;




SELECT
Contract,
COUNT(*) AS Customers,
SUM(Churn) AS Churned,
ROUND(
SUM(Churn)*100.0/COUNT(*),
2
) AS Churn_Rate
FROM customer_churn
GROUP BY Contract
ORDER BY Churn_Rate DESC;


SELECT
PaymentMethod,
SUM(Churn) AS Churned
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY Churned DESC;

SELECT
PaymentMethod,
COUNT(*) AS Customers,
SUM(Churn) AS Churned,
ROUND(
SUM(Churn)*100.0/COUNT(*),
2
) AS Churn_Rate
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;


SELECT
SeniorCitizen,
COUNT(*) AS Customers,
SUM(Churn) AS Churned,
ROUND(
SUM(Churn)*100.0/COUNT(*),
2
) AS Churn_Rate
FROM customer_churn
GROUP BY SeniorCitizen;


SELECT
CASE
WHEN Tenure<=12 THEN '0-12 Months'
WHEN Tenure<=24 THEN '13-24 Months'
WHEN Tenure<=48 THEN '25-48 Months'
ELSE '49+ Months'
END AS Tenure_Group,

COUNT(*) Customers,
SUM(Churn) Churned,

ROUND(
SUM(Churn)*100.0/COUNT(*),
2
) AS Churn_Rate

FROM customer_churn

GROUP BY Tenure_Group

ORDER BY Customers DESC;


SELECT
CASE
WHEN MonthlyCharges<30 THEN 'Low'
WHEN MonthlyCharges<70 THEN 'Medium'
ELSE 'High'
END AS Charge_Group,

COUNT(*) AS Customers,

SUM(Churn) AS Churned,

ROUND(
SUM(Churn)*100.0/COUNT(*),
2
) AS Churn_Rate

FROM customer_churn

GROUP BY Charge_Group

ORDER BY Churn_Rate DESC;



SELECT
Contract,
CASE
WHEN MonthlyCharges<30 THEN 'Low'
WHEN MonthlyCharges<70 THEN 'Medium'
ELSE 'High'
END AS Charge_Group,

COUNT(*) Customers,

SUM(Churn) Churned,

ROUND(
SUM(Churn)*100.0/COUNT(*),2
) AS Churn_Rate

FROM customer_churn

GROUP BY Contract, Charge_Group

ORDER BY Churn_Rate DESC;