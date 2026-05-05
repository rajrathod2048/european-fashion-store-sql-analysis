SELECT CASE 
	   WHEN discounted = 1 THEN 'Discounted' ELSE 'Full Price' END AS order_type,
       COUNT(sale_id)              AS orders,
       ROUND(SUM(total_amount), 2) AS revenue,
       ROUND(AVG(total_amount), 2) AS avg_order_value
FROM sales
GROUP BY discounted;