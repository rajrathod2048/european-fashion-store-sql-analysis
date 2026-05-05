SELECT 
    s.country, p.product_name, p.category, s.stock_quantity
FROM
    stock s
        JOIN
    products p ON s.product_id = p.product_id
WHERE
    s.stock_quantity < 20
ORDER BY s.country , s.stock_quantity ASC;