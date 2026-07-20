CREATE DATABASE IF NOT EXISTS sql_training;
USE sql_training;

DROP TABLE IF EXISTS employee;
CREATE TABLE employee (
    emp_id        INT PRIMARY KEY AUTO_INCREMENT,
    first_name    VARCHAR(50),
    last_name     VARCHAR(50),
    email         VARCHAR(100),
    department    VARCHAR(50),
    salary        DECIMAL(10,5),
    bonus_pct     DECIMAL(5,2),
    hire_date     DATE,
    birth_date    DATE,
    last_login    DATETIME
);

INSERT INTO employee
(first_name, last_name, email, department, salary, bonus_pct, hire_date, birth_date, last_login)
VALUES
('Amit',    'Sharma',   'amit.sharma@company.com',    'Sales',       55000.756, 8.5,  '2019-03-15', '1990-06-12', '2026-07-01 09:15:00'),
('Priya',   'Verma',    'priya.verma@company.com',    'Marketing',   62000.333, 10.25,'2020-07-22', '1988-11-25', '2026-07-05 14:42:00'),
('Rahul',   'Nair',     'rahul.nair@company.com',     'IT',          78500.999, 12.0, '2018-01-10', '1992-02-18', '2026-07-10 08:05:00'),
('Sneha',   'Iyer',     'sneha.iyer@company.com',     'Finance',     49500.125, 6.75, '2021-11-05', '1995-09-30', '2026-06-28 17:30:00'),
('Karan',   'Malhotra', 'karan.malhotra@company.com', 'IT',          91000.5,   15.0, '2016-05-19', '1985-04-02', '2026-07-11 11:20:00'),
('Neha',    'Gupta',    'neha.gupta@company.com',     'Sales',       53000.0,   9.4,  '2022-02-28', '1998-01-15', NULL),
('Vikram',  'Singh',    'vikram.singh@company.com',   'HR',          47000.45,  5.5,  '2023-08-14', '1993-07-08', '2026-07-12 19:10:00'),
('Ananya',  'Das',      'ananya.das@company.com',     'Marketing',   58000.876, 7.2,  '2017-09-01', '1991-12-20', '2026-07-09 10:00:00'),
('Rohan',   'Kapoor',   'rohan.kapoor@company.com',   'Finance',     67000.654, 11.1, '2019-12-12', '1989-03-27', '2026-07-02 13:55:00'),
('Ishita',  'Joshi',    'ishita.joshi@company.com',   'HR',          51000.2,   8.0,  '2020-04-04', '1996-10-10', '2026-07-07 16:25:00');

select * from employee;


-- Numeric functions ---
-- ----------------- ---

-- round every employees salary to nearest whole number
SELECT first_name, salary,
       ROUND(salary) AS rounded_salary
FROM employee;

-- display each salary truncated to 1 decimal place (no rounding)
SELECT first_name, salary,
       TRUNCATE(salary, 1) AS truncated_salary
FROM employee;

-- calculate each employee's monthly salary (salary/12) , round to 2 decimals
SELECT first_name, salary,
       ROUND(salary / 12, 2) AS monthly_salary
FROM employee;

-- calculate the bonus amount (salary * bonus/100) for each employee, rouunded to 2 decimal place and label the column "bonus_amount"
SELECT first_name,
       salary,
       bonus_pct,
       ROUND((salary * bonus_pct) / 100, 2) AS bonus_amount
FROM employee;

-- find the diff btw each employee's salary ant the average salary of all employees, and show its absolute value
SELECT first_name,
       salary,
       ROUND((SELECT AVG(salary) FROM employee),2) AS avg_salary,
       ABS(salary - (SELECT AVG(salary) FROM employee)) AS salary_difference
FROM employee;

-- display the ceilling and floor values of each employee's salary side by side
SELECT first_name,
       salary,
       CEIL(salary) AS ceiling_salary,
       FLOOR(salary) AS floor_salary
FROM employee;

-- using MOD(), list only employees whose emp_id is an odd number
SELECT *
FROM employee
WHERE MOD(emp_id, 2) = 1;

-- find the square root of each employee's salary
SELECT first_name,
       salary,
       ROUND(SQRT(salary),2) AS square_root_salary
FROM employee;

-- Among (salary,bonus_pct*10000), display the greater value for each employee usig GREATEST() 
SELECT first_name,
       salary,
       bonus_pct,
       GREATEST(salary, bonus_pct * 10000) AS greater_value
FROM employee;


-- Date And Time Function --
-- ---------------------- --

-- display each employee's hire_date formatted as "DD MM YYYY"
SELECT first_name,
       hire_date,
       DATE_FORMAT(hire_date, '%d %m %Y') AS formatted_hire_date
FROM employee;

-- calculate the exact number of days each employee has worked at the company (from hire_date)
SELECT first_name,
       hire_date,
       DATEDIFF(CURDATE(), hire_date) AS days_worked
FROM employee;

-- claculate each employee's current age in year using birth date
SELECT first_name,
       birth_date,
       TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) AS age
FROM employee;

-- display the day of the week on which each employee was hired (eg "Friday")
SELECT first_name,
       hire_date,
       DAYNAME(hire_date) AS hire_day
FROM employee;

-- find employees who were hired in the month of december
SELECT *
FROM employee
WHERE MONTH(hire_date) = 12;

-- add 3 years to each employee's hire_date and display it as their "Eligible for pension" date
SELECT first_name,
       hire_date,
       DATE_ADD(hire_date, INTERVAL 3 YEAR) AS eligible_for_pension
FROM employee;

-- find the last date of the month in which each employee was born
SELECT first_name,
       birth_date,
       LAST_DAY(birth_date) AS last_day_of_birth_month
FROM employee;

-- list employees hired in the last 5 years, ordered by the most recently hired first
SELECT *
FROM employee
WHERE hire_date >= DATE_SUB(CURDATE(), INTERVAL 5 YEAR)
ORDER BY hire_date DESC;

-- display the year and quater of each employee's hire_date , eg "2019 - Q1" 
SELECT first_name,
       hire_date,
       CONCAT(YEAR(hire_date), ' - Q', QUARTER(hire_date)) AS year_quarter
FROM employee;