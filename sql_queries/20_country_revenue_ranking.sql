-- 20. Country Revenue Ranking and Cumulative Contribution

WITH country_revenue AS (
    SELECT
        country,
        SUM(revenue) AS total_revenue
    FROM retail_transactions
    GROUP BY country
)

SELECT
    country,
    ROUND(total_revenue, 2) AS total_revenue,
    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank,
    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY total_revenue DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS cumulative_revenue,
    ROUND(
        SUM(total_revenue) OVER (
            ORDER BY total_revenue DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) * 100.0
        / SUM(total_revenue) OVER (),
        2
    ) AS cumulative_revenue_percentage
FROM country_revenue
ORDER BY revenue_rank;