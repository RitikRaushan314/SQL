USE lpu_db;

-- Insert Records
INSERT INTO lpu_students
(first_name, middle_name, last_name, Reg_id, branch, batch, cgpa, age, city,
is_placed, student_name, gender, semester, email, phone_no,
admission_date, fees, attendance)
VALUES
('Ankit', 'Kumar', 'Raj', 2301001, 'CSE', 2023, 7.45, 21, 'Patna',
1, 'Ankit Kumar Raj', 'Male', 6, 'ankit1@gmail.com', '9876543210',
'2023-08-15', 95000.00, 87.50),

('Priya', '', 'Sharma', 2301002, 'ECE', 2023, 8.32, 20, 'Delhi',
1, 'Priya Sharma', 'Female', 4, 'priya1@gmail.com', '9876543211',
'2024-08-10', 92000.00, 91.20),

('Rahul', '', 'Kumar', 2301003, 'CSE', 2022, 6.89, 22, 'Lucknow',
0, 'Rahul Kumar', 'Male', 8, 'rahul1@gmail.com', '9876543212',
'2022-08-12', 98000.00, 78.40),

('Sneha', '', 'Gupta', 2301004, 'ME', 2025, 9.10, 19, 'Jaipur',
0, 'Sneha Gupta', 'Female', 2, 'sneha1@gmail.com', '9876543213',
'2025-08-16', 88000.00, 95.80),

('Aman', '', 'Verma', 2301005, 'CE', 2023, 7.95, 21, 'Chandigarh',
1, 'Aman Verma', 'Male', 6, 'aman1@gmail.com', '9876543214',
'2023-08-15', 90000.00, 82.70),

('Neha', '', 'Singh', 2301006, 'CSE', 2024, 8.75, 20, 'Mumbai',
1, 'Neha Singh', 'Female', 4, 'neha1@gmail.com', '9876543215',
'2024-08-12', 97000.00, 89.30),

('Rohit', '', 'Yadav', 2301007, 'EEE', 2022, 6.50, 23, 'Kanpur',
0, 'Rohit Yadav', 'Male', 8, 'rohit1@gmail.com', '9876543216',
'2022-08-14', 86000.00, 74.10),

('Pooja', '', 'Mishra', 2301008, 'CSE', 2023, 8.20, 21, 'Varanasi',
1, 'Pooja Mishra', 'Female', 6, 'pooja1@gmail.com', '9876543217',
'2023-08-15', 95000.00, 88.00),

('Karan', '', 'Patel', 2301009, 'ECE', 2024, 7.30, 20, 'Ahmedabad',
0, 'Karan Patel', 'Male', 4, 'karan1@gmail.com', '9876543218',
'2024-08-12', 92000.00, 79.50),

('Riya', '', 'Jain', 2301010, 'IT', 2025, 9.30, 19, 'Indore',
0, 'Riya Jain', 'Female', 2, 'riya1@gmail.com', '9876543219',
'2025-08-16', 91000.00, 96.20);

-- Display All Records
SELECT * FROM lpu_students;

-- Count Total Students
SELECT COUNT(*) AS total_students
FROM lpu_students;

-- Display Selected Columns
SELECT student_id, student_name, branch
FROM lpu_students;

-- Display Unique Cities
SELECT DISTINCT city
FROM lpu_students;

-- Count Students Branch-wise
SELECT branch, COUNT(*) AS total_students
FROM lpu_students
GROUP BY branch;

-- Students from CSE
SELECT *
FROM lpu_students
WHERE branch = 'CSE';

-- First Name Starts with A
SELECT *
FROM lpu_students
WHERE first_name LIKE 'A%';

-- City Starts with N
SELECT *
FROM lpu_students
WHERE city LIKE 'N%';

-- Students Not in Mechanical Engineering
SELECT *
FROM lpu_students
WHERE branch <> 'Mechanical Engineering';

-- CSE Students Aged Between 19 and 22
SELECT *
FROM lpu_students
WHERE age BETWEEN 19 AND 22
AND branch = 'CSE';

-- Sort by CGPA Descending
SELECT *
FROM lpu_students
ORDER BY cgpa DESC;

-- Delhi Students with CGPA Greater Than 8.5
SELECT student_name, city
FROM lpu_students
WHERE city = 'Delhi'
AND cgpa > 8.5;

-- Students Not from Delhi
SELECT *
FROM lpu_students
WHERE city <> 'Delhi';

-- Students Whose Name Starts with S and City is Delhi or Jaipur
SELECT *
FROM lpu_students
WHERE first_name LIKE 'S%'
AND (city = 'Delhi' OR city = 'Jaipur');