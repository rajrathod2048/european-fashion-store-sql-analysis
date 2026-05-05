SELECT 
    c.customer_id, ROUND(SUM(s.total_amount), 2) spendings
FROM
    customers c
        JOIN
    sales s ON c.customer_id = s.customer_id
GROUP BY customer_id
ORDER BY spendings DESC
LIMIT 10;