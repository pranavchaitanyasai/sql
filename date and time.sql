use joints;
CREATE TABLE orders (
    order_id INT,
    customer_name VARCHAR(50),
    order_date DATE,
    shipped_date DATE,
    order_timestamp TIMESTAMP,
    amount DECIMAL(10,2)
);

INSERT INTO orders VALUES
(101, 'John', '2025-01-15', '2025-01-18', '2025-01-15 10:30:00', 250.50),
(102, 'Alice', '2025-02-20', '2025-02-25', '2025-02-20 14:45:00', 500.00),
(103, 'Bob', '2025-03-10', '2025-03-12', '2025-03-10 09:15:00', 175.75),
(104, 'Emma', '2025-04-05', '2025-04-09', '2025-04-05 16:20:00', 800.00),
(105, 'David', '2025-05-01', NULL, '2025-05-01 11:10:00', 320.00);
select * from orders;

SELECT YEAR(order_date) AS year,MONTH(order_date) AS month,DAY(order_date) AS day FROM orders;

SELECT DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_date FROM orders;

SELECT order_id, DATEDIFF(shipped_date, order_date) AS days_taken FROM orders;
USE nc;

select * from telcocustomerchurn;
-- regularexpraCTION
select count(*) from telcocustomerchurn  where PaymentMethod regexp'^e';