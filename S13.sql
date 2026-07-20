USE sql_training;

select * from employee;

-- creating view
create view employee_basic as 
select first_name,last_name,department,salary from employee;

select * from employee_basic;
show full tables where table_type = 'VIEW';
desc employee_basic;


-- view with filter
create view high_salary as
select * from employee where salary>70000;

select * from high_salary;

-- update through view
SET SQL_SAFE_UPDATES = 1;
update employee_basic set salary=75000 where first_name='Neha';

select first_name,salary from employee where first_name='Neha';

-- replace and drop view
create or replace view employee_basic as
select first_name,department,salary from employee;

select * from employee_basic;

create view temp_view as
select * from employee;

drop view temp_view;

-- q1 create delhi employee view.
create view it_emp as
select * from employee where department = 'IT';
select * from it_emp;

-- q2 create name and salary view.
create  view name_salary as
select first_name,last_name,salary from employee;
select * from name_salary;

-- q3 employee hired after 2023.
CREATE VIEW hired_after_2023 AS
SELECT *
FROM employee
WHERE YEAR(hire_date) > 2023;
select * from hired_after_2023;

-- q4 it department only
CREATE VIEW it_department AS
SELECT *
FROM employee
WHERE department = 'IT';
select * from it_department;


-- index --

-- create index
create index idx_email on employee(email);
show index from employee;

create index idx_dep_sal on employee(department,salary);
show indexes from employee;

-- unique index
create unique index idx_name on employee(first_name);
show index from employee;

-- drop index
drop index idx_phone on employee;
show indexes from employee;



-- Practice

-- q1 create a view named top_paid_it_employee that contains only employee from the IT department having salary greater than 70000. 
--    display the records ordered by salary in descending order. 
create view top_paid_it_employee as
select * from employee where salary > 70000
order by salary desc;
select * from top_paid_it_employee;

-- q2 create a view named annual_salary_view displaying Employee ID ,full name, department, monthly salary and annual salary
create or replace view annual_salary_view as
select emp_id,concat(first_name," ",last_name) as full_name,department,salary/12 as monthly_salary,salary from employee;
select * from annual_salary_view;

-- q3 create a view named department_salary_summary showing Department, total Employees, Average Salary and Higest Salary. 
CREATE VIEW department_salary_summary AS
SELECT department,
       COUNT(*) AS total_employees,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary
FROM employee
GROUP BY department;

-- q4 create a view displaying employee who joined after 1 january 2023. show Employee name,department,hire date and city.
CREATE VIEW employee_after_2023 AS
SELECT first_name,
       last_name,
       department,
       hire_date
FROM employee
WHERE hire_date > '2023-01-01';

-- q5 create a view containing employee whose salary is greater than the average salary of all employee. display name,department and salary.
CREATE VIEW above_average_salary AS
SELECT first_name,
       last_name,
       department,
       salary
FROM employee
WHERE salary >
(
    SELECT AVG(salary)
    FROM employee
);

-- q6 the HR team frequently searches employee using email address. create an appropriate index, veryfy it, and then delete it.
CREATE INDEX idx_email
ON employee(email);
SHOW INDEXES
FROM employee;
DROP INDEX idx_email
ON employee;

-- q7 the finance team frequently execute: select from employee where department = "Finance" and city = "Patna",
--     create the most suitable composite iindex and display all indexes.
CREATE INDEX idx_dept_city
ON employee(department, email);
SHOW INDEXES
FROM employee;

-- q8 create a view showing employee whose city starts with "D" and salary is greater than 50000. display the results ordered by latest hire_date.
CREATE VIEW department_high_salary AS
SELECT *
FROM employee
WHERE department = "IT"
  AND salary > 50000
ORDER BY hire_date DESC;

-- q9 create a view showing only those department where the average salary is greater than 65000. display department, number of employee and average salary. 
CREATE VIEW avg_salary_departments AS
SELECT department,
       COUNT(*) AS total_employees,
       AVG(salary) AS average_salary
FROM employee
GROUP BY department
HAVING AVG(salary) > 65000;

-- q10 create a view named employee_report containg Employee Id, full name, department,city,salary and a salary category using CASE:
--     high(>=80000)   medium(60000-79999)  low((<60000)
CREATE VIEW employee_report AS
SELECT
    emp_id AS employee_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    department,
    salary,
    CASE
        WHEN salary >= 80000 THEN 'High'
        WHEN salary BETWEEN 60000 AND 79999.99 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employee;

SELECT * FROM employee_report;