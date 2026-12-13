USE churn_db;

-- 1. Overall churn and monthly revenue lost
SELECT COUNT(*) AS customers,
       SUM(churn_flag) AS churned,
       ROUND(AVG(churn_flag) * 100, 1) AS churn_rate_pct,
       ROUND(SUM(MonthlyCharges * churn_flag), 2) AS monthly_revenue_lost
FROM customers;

-- 2. Churn by contract type
SELECT Contract,
       COUNT(*) AS customers,
       ROUND(AVG(churn_flag) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- 3. Churn and retention by tenure
SELECT tenure_group,
       COUNT(*) AS customers,
       ROUND(AVG(churn_flag) * 100, 1) AS churn_rate_pct,
       ROUND(AVG(1 - churn_flag) * 100, 1) AS retention_rate_pct
FROM customers
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- 4. Most valuable customers
WITH ranked AS (
    SELECT TotalCharges, churn_flag,
           NTILE(4) OVER (ORDER BY TotalCharges DESC) AS value_quartile
    FROM customers
)
SELECT value_quartile,
       COUNT(*) AS customers,
       ROUND(SUM(TotalCharges), 0) AS total_revenue,
       ROUND(AVG(churn_flag) * 100, 1) AS churn_rate_pct
FROM ranked
GROUP BY value_quartile
ORDER BY value_quartile;

-- 5. Where the most revenue is lost
SELECT Contract, InternetService,
       COUNT(*) AS customers,
       ROUND(AVG(churn_flag) * 100, 1) AS churn_rate_pct,
       ROUND(SUM(MonthlyCharges * churn_flag), 0) AS monthly_revenue_lost
FROM customers
GROUP BY Contract, InternetService
ORDER BY monthly_revenue_lost DESC;