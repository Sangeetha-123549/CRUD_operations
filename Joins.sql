CREATE DATABASE company25;
USE company25;
CREATE TABLE company33 (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    location VARCHAR(50)
);
INSERT INTO company33 VALUES
(10, 'IT', 'Chennai'),
(20, 'HR', 'Bangalore'),
(30, 'NON_IT', 'Delhi');
CREATE TABLE Employee6 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    age INT,
    company_id INT,
    manager_id INT,
    city VARCHAR(100),
    FOREIGN KEY (company_id)
    REFERENCES company33(company_id)
);
INSERT INTO Employee6 VALUES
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
SELECT * FROM company33;
SELECT * FROM Employee6;
select distinct city from Employee6;
SELECT * 
FROM Employee6
order  BY company_id asc;
select emp_name,salary,
case
when salary >= 80000 then 'high salary'
when salary >=50000 then 'medium salary'
else 'low salary'
END as salary_category
from Employee6;
select
COUNT(*) AS total_employee,
MIN(salary) as lowest_salary,
MAX(salary) as highest_salary,
sum(salary) as average_salary,
avg (salary) as total_salary
from Employee6;
select emp_name,
salary,
RANK() over (order by salary asc) as salary_rank 
from Employee6;
select 
emp_name,
company_id,
salary,
rank() over(
partition by company_id
order by  salary desc
) as company_rank 
from Employee6;
select 
e.emp_id,
e.emp_name,
c.company_name
from Employee5 e
inner join company31 c 
on e.company_id=c.company_id;
select emp_name,salary 
from employee6
where salary > (
select avg(salary)
from Employee6
);
Select emp_name,company_id
from Employee6
where company_id in(
select company_id
from company33
where company_name in('IT','HR')
);
Select emp_name,company_id
from Employee6
where company_id in(
select company_id
from company33
where location in('Chennai','Delhi')
);
select emp_name,salary,company_id
from Employee6
where salary > ANY(
select salary
from Employee6 where company_id=11
); 
select company_name
from company33 c
where exists(
select*
from Employee6 e
where e.company_id=c.company_id
);
select
e.emp_name,
e.salary,
e.company_id
from employee6 e
where e.salary > (
select avg(e2.salary)
from Employee6 e2
where e2.company_id=e.company_id
);
