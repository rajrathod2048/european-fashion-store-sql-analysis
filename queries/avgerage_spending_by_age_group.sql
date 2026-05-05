SELECT 
    c.age_range AS age_range,
    COUNT(s.sale_id) AS total_orders,
    ROUND(AVG(s.total_amount), 2) AS avg_spending,
    ROUND(SUM(s.total_amount), 2) AS total_revenue
FROM
    customers c
        JOIN
    sales s ON c.customer_id = s.customer_id
GROUP BY age_range
ORDER BY avg_spending DESC;