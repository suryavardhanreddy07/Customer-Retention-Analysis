-- 19. Country-Wise Customer and Revenue Analysis

SELECT
    country,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(
        SUM(revenue) / COUNT(DISTINCT invoice),
        2
    ) AS average_order_value
FROM retail_transactions
GROUP BY country
ORDER BY total_revenue DESC;