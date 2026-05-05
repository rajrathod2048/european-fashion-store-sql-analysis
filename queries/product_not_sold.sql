SELECT 
    p.product_id, p.product_name, p.category
FROM
    products p
        LEFT JOIN
    salesitems si ON p.product_id = si.product_id
WHERE
    si.item_id IS NULL;