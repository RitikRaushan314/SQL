use lpu_db;

-- find the total no. of student
select count(student_id) from lpu_students;

-- average cgpa
select AVG(cgpa) from lpu_students;

-- higest attendance
select MAX(attendance) from lpu_students;

-- minimum age
select MIN(age) from lpu_students;

-- total fee collected
select SUM(fees) from lpu_students;

-- student from delhi
select student_name from lpu_students where city="delhi";

-- avg age of it student
select avg(age) from lpu_students where branch="it";

-- minimun cgpa of cse student
select MIN(cgpa) from lpu_students where branch="cse";

-- name start with A
select * from lpu_students where student_name like "A%";


-- c1 avg fee of student, city is delhi, cgpa atleat 8
select avg(fees) from lpu_students where city="delhi" and cgpa>=8;

-- c2 name end with a, age between 18 and 22
select student_name from lpu_students where student_name like "%a" and (age between 18 and 22);

-- c3 higest attendance, except mechanical brach
select MAX(attendance) from lpu_students where branch <> "me";

-- c4 total fees, whose email is available
select SUM(fees) from lpu_students where email is not null;

-- c5 minimum cgpa, whose name start with S 
select MIN(cgpa) from lpu_students where student_name like "s%";

-- avg cgpa branch wise
select branch,avg(cgpa) from lpu_students group by branch;

-- count of student branch wise
select branch,count(*) from lpu_students group by branch;

-- student city wise
select city,count(*) from lpu_students group by city;

-- total fee branch wise
select branch,sum(fees) from lpu_students group by branch;

-- higest cgpa branch wise 
select branch,max(cgpa) from lpu_students group by branch;

-- minimum attendance branch wise
select branch,min(attendance) from lpu_students group by branch;

-- city more than 5 student 
select city from lpu_students group by city having count(*)>5;

-- branch having total fees greater than 500000
select city,sum(fees) from lpu_students group by city having sum(fees)>50000;

-- city having avg attendance grater than 80
select city,avg(attendance) from lpu_students group by city having avg(attendance)>80;


-- no. of student in each branch
select branch,count(*) from lpu_students group by branch;

-- avg cgpa branch wise
select branch,avg(cgpa) from lpu_students group by branch;

-- higest attendance of each city
select city,max(attendance) from lpu_students group by city;

-- minimum fees in every branch
select branch,min(fees) from lpu_students group by branch;

-- branch having more than 8 students
select branch from lpu_students group by branch having count(*)>8;

-- avg cgpa greater than 8 city wise
select city,avg(cgpa) from lpu_students group by branch having avg(cgpa)>8;

-- total fees collection from each city
select city,sum(fees) from lpu_students group by city;

-- higest cgpa of each branch
select branch,MAX(cgpa) from lpu_students group by branch;

-- branch having min attendance below 70
select branch from lpu_students group by branch having min(attendance)<70;

-- city whose total fees collected  greater than 300000
select city,sum(fees) from lpu_students group by city having sum(fees)>300000;



-- c1 branch has collected higest fees
select branch, MAX(fees) from lpu_students group by branch order by branch desc limit 1;

-- c2 city having higest avg attendance 
SELECT city, AVG(attendance) AS avg_attendance
FROM lpu_students
GROUP BY city
ORDER BY avg_attendance DESC
LIMIT 1;

-- c3. branches having higest cgpa greater than 9
SELECT branch, MAX(cgpa) AS highest_cgpa
FROM lpu_students
GROUP BY branch
HAVING MAX(cgpa) > 9;

-- c4 city where min attendance is below 75
SELECT city, MIN(attendance) AS min_attendance
FROM lpu_students
GROUP BY city
HAVING MIN(attendance) < 75;

-- c5 branches having total fees greater than 600000
SELECT branch, SUM(fees) AS total_fees
FROM lpu_students
GROUP BY branch
HAVING SUM(fees) > 600000;

-- 21 avg attendance of every branch
SELECT branch, AVG(attendance) AS avg_attendance
FROM lpu_students
GROUP BY branch;

-- 22 total fee from each semester
SELECT semester, SUM(fees) AS total_fee
FROM lpu_students
GROUP BY semester;

-- 23 city wise student
SELECT city, COUNT(*) AS total_students
FROM lpu_students
GROUP BY city;

-- 24 branches whose avg cgpa greter than 8.5
SELECT branch, AVG(cgpa) AS avg_cgpa
FROM lpu_students
GROUP BY branch
HAVING AVG(cgpa) > 8.5;

-- 25 higest cgpa obtained in each semester
SELECT semester, MAX(cgpa) AS highest_cgpa
FROM lpu_students
GROUP BY semester;
