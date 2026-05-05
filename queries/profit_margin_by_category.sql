SELECT category,
       ROUND(AVG(catalog_price), 2) AS avg_price,
       ROUND(AVG(cost_price), 2)    AS avg_cost,
       ROUND(AVG((catalog_price - cost_price) / catalog_price * 100), 1) AS avg_margin_pct
FROM products
GROUP BY category
ORDER BY avg_margin_pct DESC;