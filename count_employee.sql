CREATE DATABASE company23;
USE company23;
CREATE TABLE company32 (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    location VARCHAR(50)
);
INSERT INTO company32 VALUES
(10, 'IT', 'Chennai'),
(20, 'HR', 'Bangalore'),
(30, 'NON_IT', 'Delhi');
CREATE TABLE Employee4 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    age INT,
    company_id INT,
    manager_id INT,
    city VARCHAR(100),
    FOREIGN KEY (company_id)
    REFERENCES company32(company_id)
);
INSERT INTO Employee4 VALUES
(101, 'ASHOK', 1000000, 20, 10, 11, 'HYB'),
(102, 'SWATHI', 1000000, 18, 10, 12, 'TN'),
(103, 'MADHU', 1000000, 17, 30, 30, 'AP'),
(104, 'THULASI', 1000000, 18, 10, 14, 'CHT'),
(105, 'SANGI', 1000000, 20, 20, 15, 'SAT'),
(106, 'KAVYA', 1000000, 22, 10, NULL, 'CHENNAI'),
(107, 'BABU', 1000000, 40, 30, 17, 'TPT'),
(108, 'ACHU', 1000000, 21, 20, 18, 'TN'),
(109, 'FARU', 1000000, 23, 20, 19, 'MUMBAI'),
(110, 'BURRI', 1000000, 19, 30, 20, 'HYB');
SELECT * FROM company32;
SELECT * FROM Employee4;
SELECT company_id, COUNT(*) AS total_employees
FROM Employee4
GROUP BY company_id;
