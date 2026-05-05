SELECT 
    CASE
        WHEN discounted = 1 THEN 'With Discount'
        ELSE 'No Discount'
    END AS pricing,
    COUNT(*) AS line_items,
    ROUND(AVG(original_price), 2) AS avg_original_price,
    ROUND(AVG(unit_price), 2) AS avg_paid_price,
    ROUND(AVG(CAST(REPLACE(discount_percent, '%', '') AS DECIMAL (5 , 2 ))),
            1) AS avg_discount_pct
FROM
    salesitems
GROUP BY discounted;