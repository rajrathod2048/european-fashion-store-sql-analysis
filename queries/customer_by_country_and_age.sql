SELECT 
    country, age_range, COUNT(DISTINCT customer_id) AS cutomers
FROM
    customers
GROUP BY country , age_range;