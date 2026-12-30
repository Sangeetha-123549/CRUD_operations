CREATE DATABASE IF NOT EXISTS CollegeManagement;
USE CollegeManagement;
CREATE TABLE Department2(
    DepartmentID VARCHAR(20) PRIMARY KEY,
    DepartmentName VARCHAR(100)
);
CREATE TABLE Course(
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Credits INT,
    DepartmentID VARCHAR(20),
    FOREIGN KEY (DepartmentID)
    REFERENCES Department2(DepartmentID)
);
CREATE TABLE Student3(
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    BirthDate DATE,
    Age INT
);
CREATE TABLE Professor(
    ProfessorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DepartmentID VARCHAR(20),
    FOREIGN KEY (DepartmentID)
    REFERENCES Department2(DepartmentID)
);
CREATE TABLE Enrollment(
    StudentID INT,
    CourseID INT,
    Grade VARCHAR(5),
    College VARCHAR(100),
    PRIMARY KEY(StudentID, CourseID),
    FOREIGN KEY(StudentID)
    REFERENCES Student3(StudentID),
    FOREIGN KEY(CourseID)
    REFERENCES Course(CourseID)
);
INSERT INTO Department2
(DepartmentID, DepartmentName)
VALUES
('4381', 'Information Systems'),(4384,'AI'),(4383,'ML');
INSERT INTO Course
(CourseID, CourseName, Credits, DepartmentID)
VALUES
(6210, 'Database Management System',
4, 'INFO');
INSERT INTO Student3
(StudentID, FirstName, LastName, BirthDate, Age)
VALUES
(2403, 'Kotireddy', 'Baddam',
NULL, 21);
INSERT INTO Professor
(ProfessorID, FirstName, LastName, DepartmentID)
VALUES
(9056, 'Praveen', 'Dulam', 'INFO');
INSERT INTO Enrollment
(StudentID, CourseID, Grade, College)
VALUES
(2403, 6210, 'A',
'College of Engineering');
SELECT * FROM Department2;
SELECT * FROM Course;
SELECT * FROM Student;
SELECT * FROM Professor;
SELECT * FROM Enrollment;
DESC Department2;
DESC Course;
DESC Student;
DESC Professor;
DESC Enrollment;
SELECT
    Student3.StudentID,
    Student3.FirstName,
    Student3.LastName,
    Course.CourseName,
    Enrollment.Grade
FROM Student3
INNER JOIN Enrollment
ON Student.StudentID = Enrollment.StudentID
INNER JOIN Course
ON Enrollment.CourseID = Course.CourseID;
SELECT
    Course.CourseID,
    Course.CourseName,
    Course.Credits,
    Department.DepartmentName
FROM Course
INNER JOIN Department2
ON Course.DepartmentID = Department.DepartmentID;
SELECT
    Professor.ProfessorID,
    Professor.FirstName,
    Professor.LastName,
    Department2.DepartmentName
FROM Professor
INNER JOIN Department
ON Professor.DepartmentID =
   Department.DepartmentID;
SELECT COUNT(*) AS TotalStudents
FROM Student3;
SELECT COUNT(*) AS TotalCourses
FROM Course;
SELECT COUNT(*) AS TotalProfessors
FROM Professor;
