SELECT channel,
       COUNT(sale_id)              AS orders,
       ROUND(SUM(total_amount), 2) AS revenue,
       ROUND(AVG(total_amount), 2) AS avg_order_value
FROM sales
GROUP BY channel;