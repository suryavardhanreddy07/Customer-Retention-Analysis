-- 17. Product Revenue Contribution

SELECT
    stock_code,
    MAX(description) AS product_name,
    SUM(quantity) AS total_quantity_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(
        SUM(revenue) * 100.0 / SUM(SUM(revenue)) OVER (),
        2
    ) AS revenue_percentage
FROM retail_transactions
WHERE stock_code NOT IN ('M', 'POST')
GROUP BY stock_code
ORDER BY total_revenue DESC
LIMIT 20;