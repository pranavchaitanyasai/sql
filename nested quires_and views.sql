use nc;
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO department VALUES
(1,'HR','Hyderabad'),
(2,'IT','Bangalore'),
(3,'Finance','Mumbai'),
(4,'Sales','Chennai');
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);
INSERT INTO employees VALUES
(101,'Sai',45000,1),
(102,'Ravi',60000,2),
(103,'Priya',55000,2),
(104,'Anil',70000,3),
(105,'Kiran',40000,1),
(106,'Meena',80000,4),
(107,'Arjun',65000,3),
(108,'Sneha',50000,2);
select emp_name from employees where salary> (select avg(salary) from employees);
select*from telcocustomerchurn;
-- avg
select * from telcocustomerchurn where TotalCharges>(select avg(TotalCharges) from telcocustomerchurn); 
-- specific  person
select *from telcocustomerchurn where TotalCharges>(select TotalCharges from telcocustomerchurn where customerID='7590-VHVEG');
-- higgest charges
select customerID from telcocustomerchurn where TotalCharges=(select max(TotalCharges)from telcocustomerchurn);
-- secound higgest
select customerID from telcocustomerchurn where TotalCharges=(select max(TotalCharges)from telcocustomerchurn where TotalCharges <(select max(TotalCharges)from telcocustomerchurn));





-- views
create view  total as select  gender ,count(*)   from telcocustomerchurn group by gender;
select*from total;
CREATE VIEW customer_summary AS SELECT (SELECT COUNT(*) 
    FROM telcocustomerchurn
) AS total_customers,
(
    SELECT COUNT(*) 
    FROM telcocustomerchurn
    WHERE gender = 'Male'
) AS male_customers,

(
    SELECT COUNT(*) 
    FROM telcocustomerchurn
    WHERE gender = 'Female'
) AS female_customers,

(
    SELECT COUNT(*) 
    FROM telcocustomerchurn
    WHERE Churn = 'Yes'
) AS churned_customers;
select * from  customer_summary;