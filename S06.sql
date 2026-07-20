use lpu_db;

show tables;

create table departments(
	department_id int primary key,
    department_name varchar(50),
    hod_name varchar(20)
);

insert into departments
values
(101,"cse","Ritik"),
(102,"civil","Aakash"),
(103,"mec","Prakash"),
(104,"bio","Raushan"),
(105,"Agr","Amar");

select * from departments;

create table faculty(
	faculty_id int primary key,
    faculty_name varchar(50),
    department_id int,
    foreign key(department_id) references departments(department_id)
);

insert into faculty
values
(101,"Aman singh",101),
(102,"Manoj kumar",101),
(103,"Bijay singh",102),
(104,"Amit kumar",103);

create table courses(
	course_id int primary key,
    course_name varchar(50),
    faculty_id int,
    duration_months int,
    foreign key(faculty_id) references faculty(faculty_id)
);

insert into courses
values
(101,"computer",101,12),
(102,"drawing",104,6),
(103,"practical",103,12);

desc departments;
desc faculty;
desc courses;

alter table students
add column department_id int;

update students
set department_id = 101
where student_id in (101,102);

update students
set department_id = 102
where student_id in (104);

alter table students
add constraint fk_students_department
foreign key (department_id) references departments(department_id);

desc students;

alter table students
add column faculty_id int;

update students
set faculty_id = 101
where student_id in (101,103);

alter table students
add constraint fk_students_faculty
foreign key (faculty_id) references faculty(faculty_id);

desc students;



