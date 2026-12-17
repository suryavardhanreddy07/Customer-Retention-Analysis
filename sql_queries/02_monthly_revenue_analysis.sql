-- 02. Monthly Revenue Analysis

SELECT
    TO_CHAR(invoice_date, 'YYYY-MM') AS sales_month,
    COUNT(DISTINCT invoice) AS total_orders,
    COUNT(DISTINCT customer_id) AS active_customers,
    ROUND(SUM(revenue), 2) AS monthly_revenue
FROM retail_transactions
GROUP BY TO_CHAR(invoice_date, 'YYYY-MM')
ORDER BY sales_month;