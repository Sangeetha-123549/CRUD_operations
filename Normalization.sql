CREATE DATABASE NormalizationDB;
USE NormalizationDB;

-- Step 1: Create original table
CREATE TABLE Student_Details (
    Student_ID INT,
    Student_Name VARCHAR(50),
    Course_ID VARCHAR(10),
    Course_Name VARCHAR(50),
    Instructor VARCHAR(50)
);

-- Step 2: Insert records
INSERT INTO Student_Details VALUES
(101, 'Ravi', 'C01', 'Java', 'Kumar'),
(102, 'Priya', 'C02', 'Python', 'Ramesh'),
(103, 'Arun', 'C01', 'Java', 'Kumar'),
(101, 'Ravi', 'C02', 'Python', 'Ramesh'),
(104, 'Sneha', 'C03', 'SQL', 'Suresh');

-- Step 3: Display original table
SELECT * FROM Student_Details;

-- Step 4: Create Student table (3NF)
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50)
);

INSERT INTO Student
SELECT DISTINCT Student_ID, Student_Name
FROM Student_Details;

-- Step 5: Create Course table (3NF)
CREATE TABLE Course (
    Course_ID VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(50),
    Instructor VARCHAR(50)
);

INSERT INTO Course
SELECT DISTINCT Course_ID, Course_Name, Instructor
FROM Student_Details;

-- Step 6: Create Student_Course table
CREATE TABLE Student_Course (
    Student_ID INT,
    Course_ID VARCHAR(10),
    PRIMARY KEY (Student_ID, Course_ID),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);

INSERT INTO Student_Course
SELECT DISTINCT Student_ID, Course_ID
FROM Student_Details;

-- Step 7: Display normalized tables
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Student_Course;

-- Step 8: JOIN query
SELECT
    s.Student_ID,
    s.Student_Name,
    c.Course_Name,
    c.Instructor
FROM Student s
JOIN Student_Course sc
ON s.Student_ID = sc.Student_ID
JOIN Course c
ON sc.Course_ID = c.Course_ID;
