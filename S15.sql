-- ===========================================================
-- DAY_18_SQL_WINDOW_FUNCTIONS_COMPLETE.sql
-- PART 1 : Introduction + Dataset + OVER() + PARTITION BY
--           ORDER BY + ROW_NUMBER() + RANK() + DENSE_RANK()
-- Compatible with: MySQL 8.0+
-- ===========================================================

/*
WINDOW FUNCTIONS
----------------
A Window Function performs calculations across a set of rows without collapsing them like GROUP BY.

Syntax:
FUNCTION_NAME(...) OVER(
    [PARTITION BY column]
    [ORDER BY column]
)

Dataset: E-Commerce Analytics
*/

DROP DATABASE IF EXISTS ecommerce_window_demo;
CREATE DATABASE ecommerce_window_demo;
USE ecommerce_window_demo;

-- ==========================
-- TABLES
-- ==========================

CREATE TABLE categories(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE products(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY(category_id) REFERENCES categories(category_id)
);

CREATE TABLE salespersons(
    salesperson_id INT PRIMARY KEY,
    salesperson_name VARCHAR(100),
    region VARCHAR(30)
);

CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    order_date DATE,
    salesperson_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY(salesperson_id) REFERENCES salespersons(salesperson_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- ==========================
-- SAMPLE DATA
-- ==========================

INSERT INTO categories VALUES
(1,'Mobile'),
(2,'Laptop'),
(3,'Electronics'),
(4,'Accessories');

INSERT INTO products VALUES
(101,'iPhone 16',1,85000),
(102,'Galaxy S25',1,78000),
(103,'OnePlus 14',1,52000),
(201,'Dell Inspiron',2,72000),
(202,'HP Pavilion',2,68000),
(301,'Sony Smart TV',3,62000),
(302,'LG OLED TV',3,95000),
(401,'Wireless Earbuds',4,4500),
(402,'Mechanical Keyboard',4,6500),
(403,'Gaming Mouse',4,3200);

INSERT INTO salespersons VALUES
(1,'Rahul','North'),
(2,'Priya','South'),
(3,'Amit','East'),
(4,'Sneha','West');

INSERT INTO orders VALUES
(1001,'2026-01-02',1,101,2),
(1002,'2026-01-02',2,201,1),
(1003,'2026-01-03',3,301,1),
(1004,'2026-01-03',4,102,3),
(1005,'2026-01-05',1,401,10),
(1006,'2026-01-05',2,202,2),
(1007,'2026-01-06',3,302,1),
(1008,'2026-01-06',4,103,4),
(1009,'2026-01-08',1,402,5),
(1010,'2026-01-08',2,403,8),
(1011,'2026-01-09',3,101,1),
(1012,'2026-01-10',4,201,2),
(1013,'2026-01-10',1,301,2),
(1014,'2026-01-11',2,401,12),
(1015,'2026-01-12',3,102,2),
(1016,'2026-01-13',4,302,1);

CREATE VIEW ecommerce_details AS
SELECT
    o.order_id,
    o.order_date,

    s.salesperson_id,
    s.salesperson_name,
    s.region,

    p.product_id,
    p.product_name,
    c.category_id,
    c.category_name,
    p.unit_price,

    o.quantity,
    (o.quantity * p.unit_price) AS total_amount
FROM orders o
JOIN salespersons s
    ON o.salesperson_id = s.salesperson_id
JOIN products p
    ON o.product_id = p.product_id
JOIN categories c
    ON p.category_id = c.category_id;
    
select * from ecommerce_details;

-- total sales while keeping every row
select * , 
sum(total_amount) over() as overall_sales
from ecommerce_details;

-- average sales
select *,
avg(total_amount) over() as avg_sales
from ecommerce_details;

-- category wise total
select *,
sum(total_amount)  over(partition by category_name) as category_total
from ecommerce_details;

-- region wise average
select *,
avg(total_amount) over(partition by region) as region_avg_amount
from ecommerce_details;

select *,
sum(total_amount) over(order by order_date) as running_total
from ecommerce_details;

select *,
sum(total_amount) over(order by order_date desc) as reverse_running_total
from ecommerce_details;

-- overall ranking
select salesperson_name,total_amount,
row_number() over(order by total_amount desc) as overallrank
from ecommerce_details;

-- ranking within category 
select category_name,salesperson_name,total_amount,
row_number() over(partition by category_name order by total_amount desc) as categoryrank
from ecommerce_details;


-- previous order's sales amount
select order_id,order_date,total_amount,
lag(total_amount) over(order by order_date,order_id) as prev_sales
from ecommerce_details;

-- next order sales amount
select order_id,order_date,total_amount,
lead(total_amount) over(order by order_date,order_id) as next_sales
from ecommerce_details;