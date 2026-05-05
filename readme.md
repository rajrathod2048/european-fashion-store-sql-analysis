Below is a **clean, professional GitHub README.md** you can directly copy and upload.

---

# European Fashion Store — SQL Analysis Project

## Overview

This project analyzes a European fashion e-commerce dataset (Tiva brand) to extract business insights using SQL.

The dataset spans:

* 6 countries
* 2 sales channels
* 7 marketing campaigns
* Time period: **April–June 2025**

---

## Dataset Information

* **Source:** Kaggle — European Fashion Store Multitable Dataset
* **Tables:**

  * customers
  * products
  * sales
  * salesitems
  * campaigns
  * channels
  * stock
* **Total Records:** ~5,660 rows

---

## Database Schema

![alt text](images/erd-diagram.png)

---

## Tools Used

* Excel — Data cleaning
* MySQL 8.0 — Data analysis
* MySQL Workbench — Query execution

---

## Key Business Questions & SQL Queries

### 1. Revenue Trend by Month

```sql
SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS month,
    COUNT(sale_id) AS total_orders,
    ROUND(SUM(total_amount), 2) AS revenue
FROM sales
GROUP BY month
ORDER BY month;
```


---

### 2. Revenue by Campaign & Channel

```sql
SELECT 
    c.campaign_name,
    c.channel,
    COUNT(DISTINCT s.sale_id) AS orders_in_period,
    ROUND(SUM(s.total_amount), 2) AS revenue_in_period
FROM campaigns c
JOIN sales s 
ON s.sale_date BETWEEN c.start_date AND c.end_date
GROUP BY c.campaign_id, c.campaign_name, c.channel
ORDER BY revenue_in_period DESC;
```

---

### 3. Average Spending by Age Group

```sql
SELECT 
    c.age_range,
    COUNT(s.sale_id) AS total_orders,
    ROUND(AVG(s.total_amount), 2) AS avg_spending,
    ROUND(SUM(s.total_amount), 2) AS total_revenue
FROM customers c
JOIN sales s 
ON c.customer_id = s.customer_id
GROUP BY age_range
ORDER BY avg_spending DESC;
```

---

### 4. Customers Distribution by Country & Age

```sql
SELECT 
    country,
    age_range,
    COUNT(DISTINCT customer_id) AS customers
FROM customers
GROUP BY country, age_range;
```

---

### 5. Customers with No Purchases

```sql
SELECT 
    c.customer_id,
    c.country,
    c.age_range,
    c.signup_date
FROM customers c
LEFT JOIN sales s 
ON c.customer_id = s.customer_id
WHERE s.sale_id IS NULL;
```

---

### 6. Discount Impact Analysis

```sql
SELECT 
    CASE
        WHEN discounted = 1 THEN 'With Discount'
        ELSE 'No Discount'
    END AS pricing,
    COUNT(*) AS line_items,
    ROUND(AVG(original_price), 2) AS avg_original_price,
    ROUND(AVG(unit_price), 2) AS avg_paid_price,
    ROUND(AVG(CAST(REPLACE(discount_percent, '%', '') AS DECIMAL(5,2))), 1) AS avg_discount_pct
FROM salesitems
GROUP BY discounted;
```

---

### 7. Discounted Sales by Channel

```sql
SELECT 
    si.channel_campaigns,
    COUNT(DISTINCT si.sale_id) AS discounted_orders,
    ROUND(SUM(si.item_total), 2) AS discounted_revenue
FROM salesitems si
WHERE si.discounted = 1
GROUP BY si.channel_campaigns
ORDER BY discounted_revenue DESC;
```

---

### 8. Discounted vs Full Price Orders

```sql
SELECT 
    CASE 
        WHEN discounted = 1 THEN 'Discounted' 
        ELSE 'Full Price' 
    END AS order_type,
    COUNT(sale_id) AS orders,
    ROUND(SUM(total_amount), 2) AS revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM sales
GROUP BY discounted;
```

---

### 9. Month-over-Month Growth

```sql
WITH monthly AS (
  SELECT 
    DATE_FORMAT(sale_date,'%Y-%m') AS month,
    SUM(total_amount) AS revenue
  FROM sales 
  GROUP BY month
)
SELECT 
    month,
    ROUND(revenue,2) AS revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month)) 
        / LAG(revenue) OVER (ORDER BY month) * 100, 1
    ) AS mom_growth_pct
FROM monthly
ORDER BY month;
```

---

### 10. Low Stock Products

```sql
SELECT 
    s.country,
    p.product_name,
    p.category,
    s.stock_quantity
FROM stock s
JOIN products p 
ON s.product_id = p.product_id
WHERE s.stock_quantity < 20
ORDER BY s.country, s.stock_quantity ASC;
```

---

### 11. Unsold Products

```sql
SELECT 
    p.product_id,
    p.product_name,
    p.category
FROM products p
LEFT JOIN salesitems si 
ON p.product_id = si.product_id
WHERE si.item_id IS NULL;
```

---

### 12. Profit Margin by Category

```sql
SELECT 
    category,
    ROUND(AVG(catalog_price), 2) AS avg_price,
    ROUND(AVG(cost_price), 2) AS avg_cost,
    ROUND(AVG((catalog_price - cost_price) / catalog_price * 100), 1) AS avg_margin_pct
FROM products
GROUP BY category
ORDER BY avg_margin_pct DESC;
```

---

### 13. Revenue by Country

```sql
SELECT 
    country,
    COUNT(sale_id) AS total_orders,
    SUM(total_amount) AS revenue,
    AVG(total_amount) AS avg_price
FROM sales
GROUP BY country;
```

---

### 14. Revenue Split by Channel

```sql
SELECT 
    channel,
    COUNT(sale_id) AS orders,
    ROUND(SUM(total_amount), 2) AS revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM sales
GROUP BY channel;
```

---

### 15. Stock Value Analysis

```sql
SELECT 
    s.country,
    p.category,
    SUM(s.stock_quantity) AS total_units,
    ROUND(SUM(s.stock_quantity * p.cost_price), 2) AS stock_cost_value,
    ROUND(SUM(s.stock_quantity * p.catalog_price), 2) AS stock_retail_value
FROM stock s
JOIN products p 
ON s.product_id = p.product_id
GROUP BY s.country, p.category
ORDER BY s.country, stock_retail_value DESC;
```

---

### 16. Top 10 Best-Selling Products

```sql
SELECT 
    p.product_name,
    p.category,
    SUM(si.quantity) AS units_sold,
    ROUND(SUM(si.item_total), 2) AS revenue
FROM salesitems si
JOIN products p 
ON si.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue DESC
LIMIT 10;
```

---

### 17. Top 10 Customers by Spending

```sql
SELECT 
    c.customer_id,
    ROUND(SUM(s.total_amount), 2) AS spendings
FROM customers c
JOIN sales s 
ON c.customer_id = s.customer_id
GROUP BY customer_id
ORDER BY spendings DESC
LIMIT 10;
```

---

## Author

Raj Rathod