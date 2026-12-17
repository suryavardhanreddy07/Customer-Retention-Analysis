-- 06. Customer Purchase Frequency
-- Objective: Understand how frequently customers purchase.

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS total_orders
    FROM retail_transactions
    GROUP BY customer_id
)

SELECT
    total_orders,
    COUNT(*) AS customer_count
FROM customer_orders
GROUP BY total_orders
ORDER BY total_orders;