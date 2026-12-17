-- 09. Top 10 Products by Revenue
-- Objective: Identify the highest revenue-generating products.

SELECT
    stock_code,
    MAX(description) AS product_description,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM retail_transactions
WHERE stock_code NOT IN ('M', 'POST')
GROUP BY stock_code
ORDER BY total_revenue DESC
LIMIT 10;