-- 14. Customer Retention Status

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS total_orders,
        SUM(revenue) AS total_spend
    FROM retail_transactions
    GROUP BY customer_id
)

SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customers'
        ELSE 'Repeat Customers'
    END AS customer_type,
    COUNT(*) AS total_customers,
    ROUND(SUM(total_spend), 2) AS total_revenue,
    ROUND(AVG(total_spend), 2) AS average_customer_spend,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM customer_orders
GROUP BY
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customers'
        ELSE 'Repeat Customers'
    END
ORDER BY total_customers DESC;