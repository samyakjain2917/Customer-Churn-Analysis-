-- Customer Churn & Retention Analysis (SQLite-compatible)
-- 1. Overall churn rate
SELECT COUNT(*) AS total_customers,
       SUM(CASE WHEN churned='Yes' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0*SUM(CASE WHEN churned='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS churn_rate_pct
FROM customer_churn;

-- 2. Churn by plan
SELECT plan_type, COUNT(*) AS customers,
       ROUND(100.0*SUM(CASE WHEN churned='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS churn_rate_pct
FROM customer_churn GROUP BY plan_type;

-- 3. Churn by tenure band
SELECT CASE WHEN tenure_months < 12 THEN '0-11 months'
            WHEN tenure_months < 24 THEN '12-23 months'
            WHEN tenure_months < 48 THEN '24-47 months'
            ELSE '48+ months' END AS tenure_band,
       COUNT(*) AS customers,
       ROUND(100.0*SUM(CASE WHEN churned='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS churn_rate_pct
FROM customer_churn GROUP BY tenure_band;

-- 4. Support tickets vs churn
SELECT support_tickets_90d, COUNT(*) AS customers,
       ROUND(100.0*SUM(CASE WHEN churned='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS churn_rate_pct
FROM customer_churn GROUP BY support_tickets_90d ORDER BY support_tickets_90d;

-- 5. Late payment comparison
SELECT late_payment, COUNT(*) AS customers,
       ROUND(100.0*SUM(CASE WHEN churned='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS churn_rate_pct
FROM customer_churn GROUP BY late_payment;