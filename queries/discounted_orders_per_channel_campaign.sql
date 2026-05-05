SELECT 
    si.channel_campaigns,
    COUNT(DISTINCT si.sale_id) AS discounted_orders,
    ROUND(SUM(si.item_total), 2) AS discounted_revenue
FROM
    salesitems si
WHERE
    si.discounted = 1
GROUP BY si.channel_campaigns
ORDER BY discounted_revenue DESC;