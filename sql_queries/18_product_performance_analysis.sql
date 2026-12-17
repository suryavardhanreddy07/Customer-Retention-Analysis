-- 18. Product Performance Analysis

SELECT
    stock_code,
    MAX(description) AS product_name,
    COUNT(DISTINCT invoice) AS total_orders,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(
        SUM(revenue) / NULLIF(SUM(quantity), 0),
        2
    ) AS average_selling_price
FROM retail_transactions
WHERE stock_code NOT IN ('M', 'POST')
GROUP BY stock_code
ORDER BY total_revenue DESC
LIMIT 20;