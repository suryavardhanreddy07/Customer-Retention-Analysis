-- 15. Monthly Repeat Customer Analysis

WITH customer_monthly_orders AS (
    SELECT
        customer_id,
        month,
        COUNT(DISTINCT invoice) AS monthly_orders,
        SUM(revenue) AS monthly_revenue
    FROM retail_transactions
    GROUP BY customer_id, month
)

SELECT
    month,
    COUNT(DISTINCT customer_id) AS active_customers,
    COUNT(DISTINCT CASE
        WHEN monthly_orders > 1 THEN customer_id
    END) AS customers_with_multiple_monthly_orders,
    ROUND(SUM(monthly_revenue), 2) AS monthly_revenue
FROM customer_monthly_orders
GROUP BY month
ORDER BY month;