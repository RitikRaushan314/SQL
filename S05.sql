use lpu_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 15),
    gender varchar(10),
    branch VARCHAR(50) NOT NULL,
    semester int check (semester between 1 and 8),
    cgpa DECIMAL(3,2) CHECK (cgpa BETWEEN 0 AND 10),
    city VARCHAR(50) default 'Delhi',
    email varchar(50) unique,
    phone_no varchar(15) unique,
    admission_date date,
    fees decimal(10,2) check(fees>0),
    attendance decimal(5,2) check (attendance between 0 and 100)
);

desc students;

insert into students values
(101,"Ritik Raushan",20,"Male","CSE",7,6.8,"Patna","ritik123@gmail.com",6203554942,"2023-8-8",90000,85);

insert into students values
(102,"Aakash kumar",21,"Male","ME",6,8,"kanpur","aakash123@gmail.com",6203512365,"2024-8-8",100000,95),
(103,"Prakash yadav",22,"male","ECE",5,6,"lucknow","prakash123@gmail.com",6587412369,"2025-8-8",120000,90);

-- duplicate student id
insert into students values
(101,"Ritik Raushan",20,"Male","CSE",7,6.8,"Patna","ritik123@gmail.com",6203554942,"2023-8-8",90000,85);

-- duplicate email
insert into students values
(104,"Ritik Raushan",20,"Male","CSE",7,6.8,"Patna","ritik123@gmail.com",6203554123,"2023-8-8",90000,85);

-- age less than 15
insert into students values
(105,"Ritik Raushan",14,"Male","CSE",7,6.8,"Patna","ritik@gmail.com",6203554321,"2023-8-8",90000,85);

-- cgpa 11
insert into students values
(106,"Ritik",20,"Male","CSE",7,11,"Patna","ritik123.com",6203559874,"2023-8-8",90000,85);

-- fees -1000
insert into students values
(107,"Raushan",20,"Male","CSE",7,6.8,"Patna","123@gmail.com",8503554123,"2023-8-8",-1000,95);

-- without city

select * from students;

select * from students where cgpa>9;

select * from students where attendance<75;

select fees from students order by fees desc limit 10;

select city, count(*) from students group by city;

-- branch wise cgpa
select branch, avg(cgpa) from students group by branch;

-- semester wise student count
select semester,count(*) from students group by semester;

-- branches with more than 30 student
select branch,count(*) from students group by branch having count(*)>30;

-- student admitted in 2025
SELECT *
FROM students
WHERE YEAR(admission_date) = 2025;

-- student from delhi and noida
SELECT *
FROM students
WHERE city IN ('Delhi', 'Noida');

-- students whose name start with "a" 
SELECT *
FROM students
WHERE student_name LIKE 'A%';

