SELECT s.country, p.category,
       SUM(s.stock_quantity)                          AS total_units,
       ROUND(SUM(s.stock_quantity * p.cost_price), 2) AS stock_cost_value,
       ROUND(SUM(s.stock_quantity * p.catalog_price),2) AS stock_retail_value
FROM stock s
JOIN products p ON s.product_id = p.product_id
GROUP BY s.country, p.category
ORDER BY s.country, stock_retail_value DESC;