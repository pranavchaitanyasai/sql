CREATE DATABASE company_db;
USE company_db;
CREATE TABLE department (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE employee (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2),
    hire_date DATE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
INSERT INTO department (dept_name, location)
VALUES
('HR', 'Bangalore'),
('IT', 'Mysore'),
('Finance', 'Hubli');
SELECT * FROM department;
INSERT INTO employee
(name, email, salary, hire_date, dept_id)
VALUES
('Sai', 'sai@gmail.com', 50000, '2026-01-10', 1),
('Ravi', 'ravi@gmail.com', 60000, '2026-02-15', 2),
('Priya', 'priya@gmail.com', 55000, '2026-03-20', 3);
SELECT * FROM employee;
ALTER TABLE employee
ADD CONSTRAINT fk_department
FOREIGN KEY (dept_id)
REFERENCES department(dept_id);
SHOW CREATE TABLE employee;
desc employee;
use nc;
select*from TelcoCustomerChurn;