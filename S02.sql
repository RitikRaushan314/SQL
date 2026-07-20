-- Create Database
CREATE DATABASE lpu_db;

-- Use Database
USE lpu_db;

-- Create Table
CREATE TABLE lpu_students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    last_name VARCHAR(50) NOT NULL,
    Reg_id INT UNIQUE NOT NULL,
    branch VARCHAR(50) NOT NULL,
    batch INT NOT NULL,
    cgpa DECIMAL(3,2) CHECK (cgpa BETWEEN 0 AND 10),
    age INT CHECK (age >= 16),
    city VARCHAR(50),
    is_placed BOOLEAN DEFAULT FALSE
);

-- View Table Structure
DESCRIBE lpu_students;

-- Add New Columns
ALTER TABLE lpu_students
ADD COLUMN student_name VARCHAR(100),
ADD COLUMN gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
ADD COLUMN semester INT CHECK (semester BETWEEN 1 AND 8),
ADD COLUMN email VARCHAR(100) UNIQUE,
ADD COLUMN phone_no VARCHAR(15) UNIQUE,
ADD COLUMN admission_date DATE,
ADD COLUMN fees DECIMAL(10,2) CHECK (fees >= 0),
ADD COLUMN attendance DECIMAL(5,2) CHECK (attendance BETWEEN 0 AND 100);

-- View Updated Structure
DESCRIBE lpu_students;