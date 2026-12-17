-- 12. Customer Purchase Recency
-- Objective: Calculate historical customer recency.

SELECT
    customer_id,
    MAX(invoice_date)::date AS last_purchase_date,
    (
        (SELECT MAX(invoice_date)::date
         FROM retail_transactions) + 1
        - MAX(invoice_date)::date
    ) AS days_since_last_purchase,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_spend
FROM retail_transactions
GROUP BY customer_id
ORDER BY days_since_last_purchase DESC
LIMIT 20;