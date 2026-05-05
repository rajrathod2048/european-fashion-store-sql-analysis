SELECT 
    country,
    COUNT(sale_id) total_orders,
    SUM(total_amount) AS revenue,
    AVG(total_amount) AS avg_price
FROM
    sales
GROUP BY country;