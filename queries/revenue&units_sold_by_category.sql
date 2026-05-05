SELECT 
    p.category,
    COUNT(DISTINCT si.sale_id) AS orders,
    SUM(si.quantity) AS units_sold,
    ROUND(SUM(si.item_total), 2) AS revenue
FROM
    salesitems si
        JOIN
    products p ON si.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC; 