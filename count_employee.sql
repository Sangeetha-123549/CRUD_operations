CREATE DATABASE company24;
USE company24;
CREATE TABLE company31 (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    location VARCHAR(50)
);
INSERT INTO company31 VALUES
(10, 'IT', 'Chennai'),
(20, 'HR', 'Bangalore'),
(30, 'NON_IT', 'Delhi');
CREATE TABLE Employee5 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    age INT,
    company_id INT,
    manager_id INT,
    city VARCHAR(100),
    FOREIGN KEY (company_id)
    REFERENCES company31(company_id)
);
INSERT INTO Employee5 VALUES
(101, 'ASHOK', 30000, 20, 10, 11, 'HYB'),
(102, 'SWATHI', 600000, 18, 10, 12, 'TN'),
(103, 'MADHU', 80000, 17, 30, 30, 'AP'),
(104, 'THULASI',70000, 18, 10, 14, 'CHT'),
(105, 'SANGI', 80000, 20, 20, 15, 'SAT'),
(106, 'KAVYA', 80000, 22, 10, NULL, 'CHENNAI'),
(107, 'BABU', 75000, 40, 30, 17, 'TPT'),
(108, 'ACHU', 82000, 21, 20, 18, 'TN'),
(109, 'FARU', 65000, 23, 20, 19, 'MUMBAI'),
(110, 'BURRI', 43000, 19, 30, 20, 'HYB');
SELECT * FROM company31;
SELECT * FROM Employee5;
select distinct city from Employee5;
SELECT * 
FROM Employee5
order  BY company_id asc;
select emp_name,salary,
case
when salary >= 80000 then 'high salary'
when salary >=50000 then 'medium salary'
else 'low salary'
END as salary_category
from Employee5;
select
COUNT(*) AS total_employee,
MIN(salary) as lowest_salary,
MAX(salary) as highest_salary,
sum(salary) as average_salary,
avg (salary) as total_salary
from Employee5;
select emp_name,
salary,
RANK() over (order by salary asc) as salary_rank 
from Employee5;
