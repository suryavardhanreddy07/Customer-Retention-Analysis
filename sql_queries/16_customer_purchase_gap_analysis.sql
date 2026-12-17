-- 16. Customer Purchase Gap Analysis

WITH customer_purchase_dates AS (
    SELECT DISTINCT
        customer_id,
        invoice,
        invoice_date::date AS purchase_date
    FROM retail_transactions
),

purchase_gaps AS (
    SELECT
        customer_id,
        purchase_date,
        LAG(purchase_date) OVER (
            PARTITION BY customer_id
            ORDER BY purchase_date
        ) AS previous_purchase_date
    FROM customer_purchase_dates
)

SELECT
    customer_id,
    COUNT(previous_purchase_date) AS repeat_purchase_count,
    ROUND(
        AVG(purchase_date - previous_purchase_date),
        2
    ) AS average_days_between_purchases,
    MAX(purchase_date - previous_purchase_date) AS longest_purchase_gap
FROM purchase_gaps
WHERE previous_purchase_date IS NOT NULL
GROUP BY customer_id
ORDER BY average_days_between_purchases DESC
LIMIT 20;