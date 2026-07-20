drop database if exists CompanyDB;
create database CompanyDB;
use CompanyDB;

create table employees(
	emp_id int primary key,
    emp_name varchar(15),
    department varchar(15),
    salary decimal(10,2)
    );

insert into employees values
(101,"Rahul","IT",55000),
(102,"Aman","HR",42000),
(103,"Priya","Finance",70000),
(104,"Sneha","IT",60000),
(105,"Rohit","Sales",45000),
(106,"Kiran","HR",52000);

select * from employees;


-- stored procedure -- 

DELIMITER //
CREATE PROCEDURE showallemployees()
BEGIN
    SELECT * FROM employees;
END //
DELIMITER ;

CALL showallemployees();

DELIMITER //
CREATE PROCEDURE showitemployees()
BEGIN
	SELECT * FROM employees where department = "IT";
END //
DELIMITER ;

call showitemployees();

DELIMITER //
CREATE PROCEDURE employeedepartment
(
	IN dept VARCHAR(15)
)
BEGIN
    SELECT * FROM employees where department = dept;
END //
DELIMITER ;

CALL employeedepartment("IT");


DELIMITER //
CREATE PROCEDURE salarygreaterthan
(
	IN amount decimal(10,2)
)
BEGIN
    SELECT * FROM employees where salary >= amount;
END //
DELIMITER ;

CALL salarygreaterthan(60000);


-- employee filter
DELIMITER //
CREATE PROCEDURE empfilter
(
	IN dept varchar(15),
	IN minsalary decimal(10,2)
)
BEGIN
    SELECT * FROM employees where  department=dept and salary >= minsalary;
END //
DELIMITER ;

CALL empfilter("IT",50000);



show procedure status;
show create procedure showallemployees;

drop procedure  efmpilter;


-- create a procedure to display all employee
DELIMITER //
create procedure allemp()
begin
	select * from employees;
end //
DELIMITER ;

call allemp();

-- proceduer display all HR employee
DELIMITER //
create procedure hremp()
begin
	select * from employees where department = "HR";
end //
DELIMITER ;

call hremp();

-- procedure that accepts department as input
DELIMITER //
create procedure deptemp( in dept varchar(15) )
begin
	select * from employees where department = dept;
end //
DELIMITER ;

call deptemp("IT");

-- procedure that accepts minimum salary
DELIMITER //
create procedure minsalaryemp( in amount varchar(15) )
begin
	select * from employees where salary >= amount;
end //
DELIMITER ;

call minsalaryemp(60000);

-- procedure with department and salary
DELIMITER //
create procedure deptsalary( in dept varchar(15), in amount decimal(10,2) )
begin
	select * from employees where department = dept and salary >= amount;
end //
DELIMITER ;

call deptsalary("IT",60000);

-- execute each procedure with different values
show procedure status;
call allemp();
call deptemp("IT");
call minsalaryemp(50000);
call deptsalary("IT",50000);

-- diplay employee earning more than 60000
DELIMITER //
create procedure greaterthan60k(  )
begin
	select * from employees where salary >= 60000;
end //
DELIMITER ;

call greaterthan60k();

-- display finance employees
DELIMITER //
create procedure finance()
begin
	select * from employees where department = "Finance";
end //
DELIMITER ;

call finance();


-- view procedure definition
show procedure status;

-- drop a procedure and recreate it
drop procedure finance;

DELIMITER //
create procedure finance()
begin
	select * from employees where department = "Finance";
end //
DELIMITER ;



-- Trigger --


create table employee_logs(
	log_id int primary key auto_increment,
    emp_id int,
    action_type varchar(15),
    old_salary decimal(10,2),
    new_salary decimal(10,2),
    action_time timestamp default current_timestamp
    );
 
 
 
 
delimiter $$ 
create trigger trg_before_insert_salary
before insert on employees
for each row
begin
	if new.salary < 10000 then
    signal sqlstate "45000"
	set message_text = "salary cannot be below 10000";
    end if;
end $$
delimiter ;

-- test
insert into employees(emp_id,emp_name,department,salary)
values(107,"Amit","IT",25000);

insert into employees values
(108,"Riya","HR",8000);

insert into employees values
(109,"Ritaaa","HR",500);

select * from employees;






delimiter $$
create trigger trg_after_insert_log
after insert on employees
for each row
begin 
	insert into employee_logs(emp_id,action_type,new_salary)
    values(NEW.emp_id,"INSERT" , NEW.salary);
end $$
delimiter ;

insert into employees(emp_id,emp_name,department,salary)
values(110,"neha","Finance",45000);






delimiter $$
create trigger trg_before_update
before update on employees
for each row
begin
	if new.salary <= 0 then
    signal sqlstate "45000"
    set message_text = "Invalid Salary";
    end if;
end $$
delimiter ;

