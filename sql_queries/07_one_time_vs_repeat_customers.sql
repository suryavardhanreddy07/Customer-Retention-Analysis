-- 07. One-Time vs Repeat Customers
-- Objective: Calculate the repeat purchase rate.

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS total_orders
    FROM retail_transactions
    GROUP BY customer_id
),

customer_types AS (
    SELECT
        CASE
            WHEN total_orders = 1 THEN 'One-Time Customer'
            ELSE 'Repeat Customer'
        END AS customer_type
    FROM customer_orders
)

SELECT
    customer_type,
    COUNT(*) AS customer_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM customer_types
GROUP BY customer_type
ORDER BY customer_count DESC;