create database erd;
create table erd.entityss(
student_name varchar(50),
age int,
dob date,
city varchar(50));

drop database erd;

alter table erd.entityss add column collage int;
alter table erd.entityss change dob country varchar(50);
alter table erd.entityss change  rollnumber subject varchar(50);

insert into erd.entityss
(student_name,age,dob,city) value
("senthil",21,"2006-04-27","erode"),
("sethu",20,"2006-04-30","erode");


select student_name,age,dob,city from erd.entityss;


select * from erd.entityss;

truncate table erd.entityss;
set sql_safe_updates=0;

update erd.entityss
set student_name = "barath"
where age =23;


select * from erd.entityss;

-- like*-pattern matching filter
-- in - multiple value filter
-- between - range filter
-- is null - missing value filter

use erd;

CREATE DATABASE sales_db;

USE sales_db;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_status INT,
    order_date DATE,
    required_date DATE,
    shipped_date DATE,
    store_id INT,
    staff_id INT
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    brand_id INT,
    category_id INT,
    model_year INT,
    list_price DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_id INT,
    item_id INT,
    product_id INT,
    quantity INT,
    list_price DECIMAL(10,2),
    discount DECIMAL(5,2),
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

select  o.order_id,o.customer_id,o.order_date,o.order_status,oi.item_id,oi.product_id,oi.quantity,oi.list_price,oi.discount
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id;
    
SELECT oi.order_id,oi.item_id,oi.product_id,p.product_name,oi.quantity,oi.list_price,oi.discount
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id;

SELECT o.order_id,o.customer_id,o.order_date,o.order_status,oi.item_id,oi.product_id,p.product_name,oi.quantity,oi.list_price,oi.discount
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;
    
select * from stores;

select * from customers;

SELECT product_id, SUM(quantity) AS total_quantity_sold
FROM order_items
GROUP BY product_id
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT c.customer_id,c.first_name,c.last_name,COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity), 0) AS total_items_purchased,
    COALESCE(SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name;

SELECT c.customer_id,c.first_name,c.last_name,COALESCE(SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 0) AS total_revenue
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.first_name, c.last_name;
    

select * from staffs;

SELECT s.staff_id,CONCAT(s.first_name, ' ', s.last_name) AS staff_name,s.email,
COUNT(DISTINCT o.order_id) AS total_orders_handled,
COALESCE(SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 0) AS total_revenue
FROM staffs s
LEFT JOIN orders o ON s.staff_id = o.staff_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY s.staff_id,s.first_name,s.last_name,s.email
ORDER BY total_revenue DESC;

    
select * from stocks;

SELECT DISTINCT product_id
FROM stocks
WHERE quantity < 10;



