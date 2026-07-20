create database lpu_db;
use lpu_db;
show databases;

create table students_lpu(
student_name varchar(20),
Reg_ID int,
batch varchar(10),
cgpa decimal(3,2),
age int,
city varchar(20));
-- comment
/* decimal vs float   
int vs number */

DESC students_lpu;

INSERT INTO students_lpu (student_name, Reg_ID, batch, cgpa, age, city) 
VALUES
("ritik", 12300915, "CSE", 6.8, 20, "Aurangabad"),
("raushan", 12300916, "BioTech", 8.5, 21, "Daudnagar"),
("Aakash", 12305420, "Civil", 7.5, 22, "Ayodhya"),
("Amar", 12301362, "Mechanical", 5.5, 23, "Basti");

select * from students_lpu;

