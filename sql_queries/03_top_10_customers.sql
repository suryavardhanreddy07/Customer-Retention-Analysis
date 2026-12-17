-- 03. Top 10 Customers by Revenue

SELECT
    customer_id,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_spent,
    ROUND(
        SUM(revenue) / COUNT(DISTINCT invoice),
        2
    ) AS average_order_value
FROM retail_transactions
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;