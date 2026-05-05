SELECT 
    c.campaign_name,
    c.channel,
    COUNT(DISTINCT s.sale_id) AS orders_in_period,
    ROUND(SUM(s.total_amount), 2) AS revenue_in_period
FROM
    campaigns c
        JOIN
    sales s ON s.sale_date BETWEEN c.start_date AND c.end_date
GROUP BY c.campaign_id , c.campaign_name , c.channel
ORDER BY revenue_in_period DESC;