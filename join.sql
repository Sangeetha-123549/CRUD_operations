Create database ManytoOne;
use ManytoOne;
create table Dept(
department_id int primary key,
dept_name varchar(100)
);
create table Employee1(
emp_id int primary key,
emp_name varchar(50),
salary decimal(10,2),
department_id int,
foreign key(department_id)
references Dept(department_id)
);
insert into Dept values
(10,'IT'),(20,'HR'),(30,'NON_IT');
insert into Employee1 values
(101,'sangi',4500.0,10),
(102,'rekha',8500.0,20),
(103,'rishi',9000.0,30);
select e.emp_name,
d.dept_name From Employee1 e
join  dept d on e.department_id=d.department_id;
select * from Dept;
select * from Employee1;