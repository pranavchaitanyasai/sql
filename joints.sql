create database joints;
use joints;
-- customer info
create table cust_info
(
customer_id int not null auto_increment primary key,
customer_name varchar(500),
city varchar(500),
postalcode int,
country varchar(500)
);
-- order info
create table order_info
(
order_id int not null primary key,
customer_id int,
productname varchar(500),
quanity int
);
-- insert for customer info
INSERT INTO cust_info(customer_name, city, postalcode, country)
VALUES
('Kiran', 'Pune', 411001, 'India'),
('Meena', 'Delhi', 110001, 'India'),
('Arjun', 'Kolkata', 700001, 'India'),
('Sneha', 'Hyderabad', 500002, 'India'),
('Rahul', 'Jaipur', 302001, 'India'),
('Pooja', 'Ahmedabad', 380001, 'India'),
('Vikram', 'Lucknow', 226001, 'India'),
('Divya', 'Bhopal', 462001, 'India');
-- insert for order info
INSERT INTO order_info(order_id, customer_id, productname, quanity)
VALUES
(105, 3, 'Printer', 1),
(106, 4, 'Scanner', 2),
(107, 5, 'Headphones', 1),
(108, 6, 'Webcam', 3),
(109, 7, 'Smartphone', 1),
(110, 8, 'Tablet', 2),
(111, 9, 'Speaker', 1),
(112, 10, 'Router', 2),
(113, 1, 'USB Drive', 5),
(114, 2, 'External HDD', 1);
-- inner join
SELECT
c.customer_id,
c.customer_name,
c.city,
o.order_id,
o.productname,
o.quanity
FROM cust_info c
INNER JOIN order_info o
ON c.customer_id = o.customer_id;
-- left join
SELECT
c.customer_id,
c.customer_name,
o.order_id,
o.productname
FROM cust_info c
LEFT JOIN order_info o
ON c.customer_id = o.customer_id;
-- right join
SELECT
c.customer_name,
o.order_id,
o.productname
FROM cust_info c
RIGHT JOIN order_info o
ON c.customer_id = o.customer_id;
-- full outer join
SELECT
c.customer_id,
c.customer_name,
o.order_id,
o.productname
FROM cust_info c
LEFT JOIN order_info o
ON c.customer_id = o.customer_id

UNION

SELECT
c.customer_id,
c.customer_name,
o.order_id,
o.productname
FROM cust_info c
RIGHT JOIN order_info o
ON c.customer_id = o.customer_id;
select*from telcocustomerchurn;