-- ===========================================
-- SQL JOIN PRACTICE DATABASE
-- ===========================================

DROP DATABASE IF EXISTS join_practice;
CREATE DATABASE join_practice;
USE join_practice;

-- ===========================================
-- DEPARTMENT TABLE
-- ===========================================

CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

INSERT INTO Department VALUES
(1,'Computer Science'),
(2,'Information Technology'),
(3,'Electronics'),
(4,'Mechanical');

-- ===========================================
-- STUDENT TABLE
-- ===========================================

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Age INT,
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

INSERT INTO Student VALUES
(101,'Ritik',20,1),
(102,'Aman',21,2),
(103,'Priya',20,1),
(104,'Rahul',22,3),
(105,'Sneha',21,NULL),
(106,'Karan',23,2);

-- ===========================================
-- COURSE TABLE
-- ===========================================

CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

INSERT INTO Course VALUES
(201,'DBMS',1),
(202,'Operating System',1),
(203,'Python',2),
(204,'Computer Network',2),
(205,'Digital Electronics',3),
(206,'Thermodynamics',4);

-- ===========================================
-- ENROLLMENT TABLE
-- ===========================================

CREATE TABLE Enrollment (
    EnrollID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Marks INT,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

INSERT INTO Enrollment VALUES
(1,101,201,88),
(2,101,202,91),
(3,102,203,79),
(4,103,201,85),
(5,104,205,90),
(6,106,204,82);

-- INNER JOIN
SELECT s.StudentName, d.DeptName
FROM Student s
INNER JOIN Department d
ON s.DeptID = d.DeptID;