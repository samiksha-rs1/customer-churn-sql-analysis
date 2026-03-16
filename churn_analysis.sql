-- =====================================================
-- CUSTOMER CHURN SQL ANALYSIS PROJECT
-- Dataset: Telco Customer Churn
-- Description: Business analysis of customer churn behavior
-- =====================================================

-- =====================================================
-- 1. DATABASE SETUP
-- =====================================================

CREATE DATABASE churn_prediction;
USE churn_prediction; 

-- =====================================================
-- 2. DATASET VALIDATION
-- =====================================================

-- Total records in dataset

SELECT COUNT(*) FROM churn;


-- =====================================================
-- 3. CUSTOMER OVERVIEW ANALYSIS
-- =====================================================

-- 1. Total Customers 
SELECT COUNT(*) AS total_customers
FROM churn;

-- 2. Overall Churn Rate 
SELECT COUNT(*) AS total_customers,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS churn_rate_percentage
FROM churn;

-- 3. Churn by Gender 
SELECT gender,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY gender;

-- 4.Churn by Contract Type
SELECT Contract,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY Contract;

-- 5. Average Monthly Charges by Churn Status 
SELECT Churn,
ROUND(AVG(MonthlyCharges),2) AS avg_monthly_charge
FROM churn
GROUP BY Churn;

-- 6. Churn by Payment Method 
SELECT PaymentMethod,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY PaymentMethod;

-- 7.Average Tenure of Churned Vs Retained Customers 
SELECT Churn,
ROUND(AVG(tenure),2) AS avg_tenure
FROM churn
GROUP BY Churn;

-- 8. Churn by Internet Service 
SELECT InternetService,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY InternetService;

-- 9.Revenue from Active Customers
SELECT SUM(TotalCharges) AS total_revenue_active_customers
FROM churn
WHERE Churn='No';

-- 10. Revenue Lost from Churned Customers 
SELECT SUM(TotalCharges) AS revenue_lost
FROM churn
WHERE Churn='Yes';


-- 11. Customers with Highest Monthly Charges 
SELECT customerID, MonthlyCharges
FROM churn
ORDER BY MonthlyCharges DESC
LIMIT 10;


-- 12.Customers with Longest Tenure
SELECT customerID, tenure
FROM churn
ORDER BY tenure DESC
LIMIT 10;

-- 13. Churn Rate by Senior Citizen 
SELECT SeniorCitizen,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY SeniorCitizen;


-- 14. Churn Rate by Partner Status 
SELECT Partner,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY Partner;


-- 15. Top Factors Contributing to Churn 
SELECT Contract, InternetService,
COUNT(*) AS churned_customers
FROM churn
WHERE Churn='Yes'
GROUP BY Contract, InternetService
ORDER BY churned_customers DESC;


-- 16. Churn by Tenure Group 
SELECT
CASE
WHEN tenure <= 12 THEN '0-1 Year'
WHEN tenure <= 24 THEN '1-2 Years'
WHEN tenure <= 48 THEN '2-4 Years'
ELSE '4+ Years'
END AS tenure_group,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate
FROM churn
GROUP BY tenure_group
ORDER BY tenure_group;