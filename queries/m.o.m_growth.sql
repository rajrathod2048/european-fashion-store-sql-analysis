WITH monthly AS (
  SELECT DATE_FORMAT(sale_date,'%Y-%m') AS month,
         SUM(total_amount)              AS revenue
  FROM sales GROUP BY month
)
SELECT month, ROUND(revenue,2) AS revenue,
       ROUND(
         (revenue - LAG(revenue) OVER (ORDER BY month))
         / LAG(revenue) OVER (ORDER BY month) * 100, 1
       ) AS mom_growth_pct
FROM monthly
ORDER BY month;