-- 05. Monthly Revenue Growth
-- Objective: Calculate month-over-month revenue growth.

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', invoice_date) AS sales_month,
        SUM(revenue) AS monthly_revenue
    FROM retail_transactions
    GROUP BY DATE_TRUNC('month', invoice_date)
),

revenue_growth AS (
    SELECT
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)

SELECT
    TO_CHAR(sales_month, 'YYYY-MM') AS sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS growth_percentage
FROM revenue_growth
ORDER BY sales_month;