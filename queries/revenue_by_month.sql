SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month,
       COUNT(sale_id)           AS total_orders,
       ROUND(SUM(total_amount), 2) AS revenue
FROM sales
GROUP BY month
ORDER BY month;