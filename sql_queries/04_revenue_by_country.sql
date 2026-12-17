-- 04. Revenue by Country
-- Objective: Identify the highest revenue-generating countries.

SELECT
    country,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM retail_transactions
GROUP BY country
ORDER BY total_revenue DESC;