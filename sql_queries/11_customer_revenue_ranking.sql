-- 11. Customer Revenue Ranking
-- Objective: Rank customers by total revenue.

WITH customer_revenue AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS total_orders,
        SUM(revenue) AS total_revenue
    FROM retail_transactions
    GROUP BY customer_id
)

SELECT
    customer_id,
    total_orders,
    ROUND(total_revenue, 2) AS total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS customer_rank
FROM customer_revenue
ORDER BY customer_rank
LIMIT 20;