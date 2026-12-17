-- 13. Customer Purchase Frequency and Spending

SELECT
    customer_id,
    COUNT(*) AS total_orders,
    ROUND(SUM(order_revenue), 2) AS total_spend,
    ROUND(AVG(order_revenue), 2) AS average_order_value
FROM (
    SELECT
        customer_id,
        invoice,
        SUM(revenue) AS order_revenue
    FROM retail_transactions
    GROUP BY customer_id, invoice
) AS customer_orders
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 20;