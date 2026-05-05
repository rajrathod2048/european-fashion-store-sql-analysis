CREATE DATABASE fashion_store;
USE fashion_store;

CREATE TABLE customers (
  customer_id   INT PRIMARY KEY,
  country       VARCHAR(50),
  age_range     VARCHAR(10),
  signup_date   DATE
);

CREATE TABLE products (
  product_id    INT PRIMARY KEY,
  product_name  VARCHAR(100),
  category      VARCHAR(50),
  brand         VARCHAR(50),
  color         VARCHAR(30),
  size          VARCHAR(10),
  catalog_price DECIMAL(10,2),
  cost_price    DECIMAL(10,2),
  gender        VARCHAR(10)
);

CREATE TABLE channels (
  channel       VARCHAR(50) PRIMARY KEY,
  description   VARCHAR(100)
);

CREATE TABLE campaigns (
  campaign_id   INT PRIMARY KEY,
  campaign_name VARCHAR(100),
  start_date    DATE,
  end_date      DATE,
  channel       VARCHAR(50),
  discount_type VARCHAR(20),
  discount_value DECIMAL(10,2)
);

CREATE TABLE sales (
  sale_id       INT PRIMARY KEY,
  channel       VARCHAR(50),
  discounted    TINYINT(1),
  total_amount  DECIMAL(10,2),
  sale_date     DATE,
  customer_id   INT,
  country       VARCHAR(50),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE salesitems (
  item_id          INT PRIMARY KEY,
  sale_id          INT,
  product_id       INT,
  quantity         INT,
  original_price   DECIMAL(10,2),
  unit_price       DECIMAL(10,2),
  discount_applied DECIMAL(10,2),
  discount_percent DECIMAL(5,2),  -- strip % before loading
  discounted       TINYINT(1),
  item_total       DECIMAL(10,2),
  sale_date        DATE,
  channel          VARCHAR(50),
  channel_campaigns VARCHAR(50),
  FOREIGN KEY (sale_id)    REFERENCES sales(sale_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE stock (
  country        VARCHAR(50),
  product_id     INT,
  stock_quantity INT,
  PRIMARY KEY (country, product_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
); 