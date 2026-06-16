#ddl
create database nc;
use nc;
create table new_company(
first_name varchar(200),
last_name varchar(200),
title varchar(100),
age int,
salary int
);
alter table  new_company add gender varchar(15);
alter table new_company add phone_no varchar(15) NOT null;
desc new_company;
alter table new_company drop column gender;
alter table new_company rename column phone_no to gender;
insert into new_company values("sai","pranav","IT",25,45000,"male");
select*from new_company;
insert into new_company values("vijay","krishna","HR",30,65000,"male");
#dql 
create table emp_info
(
id int not null primary key,
first_name varchar(200),
last_name varchar(200),
age int,
city varchar(500),
state varchar(500)
);
INSERT INTO emp_info (id, first_name, last_name, age, city, state)
VALUES
(1, 'Sai', 'Kumar', 22, 'Bengaluru', 'Karnataka'),
(2, 'Ravi', 'Sharma', 25, 'Mumbai', 'Maharashtra'),
(3, 'Priya', 'Reddy', 21, 'Hyderabad', 'Telangana'),
(4, 'Anil', 'Patil', 28, 'Pune', 'Maharashtra'),
(5, 'Sneha', 'Gupta', 24, 'Delhi', 'Delhi'),
(6, 'Kiran', 'Verma', 27, 'Chennai', 'Tamil Nadu'),
(7, 'Neha', 'Singh', 23, 'Lucknow', 'Uttar Pradesh'),
(8, 'Arjun', 'Nair', 26, 'Kochi', 'Kerala');
select*from emp_info;
#where
select*from emp_info where age<25;
#where and and
select*from emp_info where city='Bengaluru' and age<25;
#where and or
select*from emp_info where city='Bengaluru'or city='Pune';
#not
select*from emp_info where not city='Bengaluru';
#between
select*from emp_info where age between 20 and 30;
#in
select*from emp_info where age in(22,27,23);
#like
select*from emp_info where first_name like'S%';
select*from emp_info where first_name like'%a';
#limit
select*from emp_info limit 5;
#count
select count(*) from emp_info;
#max
select max(age) from emp_info;
#min
select min(age) from emp_info;
#avg
select avg(age) from emp_info;
#sum
select sum(age)from emp_info;
-- dml comands
CREATE TABLE employe_data
(
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(500),
    last_name VARCHAR(500),
    age INT,
    des VARCHAR(500),
    salary DECIMAL(10,2)
);
INSERT INTO employe_data (first_name, last_name, age, des, salary)
VALUES
('jonie', 'weber', 22, 'programmerII', 45000.00),
('bob', 'williams', 25, 'secretaies', 55000.00),
('dirk', 'smith"s', 23, 'programmer', 40000.00);
set sql_safe_updates=0;
select*from employe_data;
-- 1
update employe_data set last_name='weber-williams' where id=1;
-- 2
update employe_data set age=age+1 where id=3;
-- 3
update employe_data set des='adminstrative assistant' where des='secretaies';
-- 4
update employe_data set salary=salary*3500 where salary< 40000;
-- 5
update employe_data set salary=salary*4500 where salary<46000;
-- 6
update employe_data set des='programmerIII' where des='programmerII';
-- 7
update employe_data set des='programmerII' where des='programmer';