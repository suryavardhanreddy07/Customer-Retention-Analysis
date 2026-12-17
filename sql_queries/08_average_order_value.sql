-- 08. Average Order Value by Customer
-- Objective: Calculate customer-level average order value.

SELECT
    customer_id,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_spend,
    ROUND(
        SUM(revenue) / COUNT(DISTINCT invoice),
        2
    ) AS average_order_value
FROM retail_transactions
GROUP BY customer_id
ORDER BY average_order_value DESC
LIMIT 20;