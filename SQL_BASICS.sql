# create database sample;
 use sample;
# alter database sample read only = 0;
# drop database sample

# HOW TO CREATE A TABLE
/* create table employee(
EmpID int,
Emp_Name varchar(50),
Emp_Salary int,
Emp_Join_Date datetime
); */

# rename table employee to workers;
# drop table employee;

# HOW TO ALTER A TABLE
/* alter table employee
add mobile_number varchar(15);
alter table employee
add email varchar(50);
alter table employee
rename column email to Emp_Email;
alter table employee
modify column email varchar(50);
alter table employee
modify column Emp_Email varchar(50)
after Emp_Name;
alter table employee
drop column Emp_Email; */

# HOW TO INSERT VALUES IN A TABLE
/* insert into employee
values (1, "Sam", "sam@abc.com", 50000, "2026-05-06", 9909098090),
	   (2, "Eugene", "Eugene@abc.com", 20000, "2026-05-06", 9923430293),
       (3, "Mark", "Mark@abc.com", 70000, "2026-05-06", 9234723747),
       (4, "Stephen", "Stephen@abc.com", 30000, "2026-05-06", 3901233847);
insert into employee (EmpID, Emp_Name)
values (5, "Riddhik"); */

# HOW TO RETRIEVE DATA FROM A TABLE
/* select Emp_Name, mobile_number from employee;
select * from employee where mobile_number = 9923430293;
select * from employee where Emp_Name = "Sam";
select * from employee where Emp_Salary >= 50000;
select * from employee where EmpID != 3;
select * from employee where Emp_Join_Date is NULL;
select * from employee where Emp_Join_Date is not NULL; */

# HOW TO EDIT SPECIFIC ENTRIES IN TABLES 
/* update employee
set Emp_Salary = 100000,
	Emp_Join_Date = "2026-05-07"
where EmpID = 5;
update employee
set Emp_Salary = null
where EmpID = 1;
update employee
set Emp_Salary = 50000;

delete from employee
where EmpID = 1; */

# HOW TO SAFEGUARD TABLE FROM WRONG QUERIES USING AUTOCOMMIT, COMMIT AND ROLLBACK
/* set autocommit = off;
delete from employee;
rollback;
insert into employee
value (1, "Sam", "sam@abc.com", 50000, "2026-05-06", 9909098090);
commit; */

# HOW TO USE current_date(), current_time(), now() FUNCTIONS
/*create table test(
				 my_date date,
                 my_time time,
                 my_datetime datetime); 
insert into test
values (current_date(), current_time(), now());
select * from test;*/

select * from employee;

# HOW TO ADD UNIQUE, NOT NULL, CHECK, DEFAULT CONTSTRAINT TO COLUMNS
/* create table Products (
		product_ID int,
        product_name varchar(50),
        product_price decimal(4, 2) not null default 0
        constraint chk_price check (product_price >= 10)
);
        
alter table Products
add constraint 
unique(product_ID);

alter table Products
alter product_price set default 0;

insert into Products
values (1, "Vada Pav", 20),
	   (2, "Vada Pav", 20),
       (3, "Bhel", 30),
       (4, "Misal", 80);

select * from Products; 
 */

# ANOTHER WAY TO ADD CHECK CONSTRAINT
/* alter table employee
add constraint chk_salary check (Emp_Salary >= 1000); 

alter table employee
drop check chk_salary; 
*/

# HOW TO ADD PRIMARY KEY
/*create table transactions(
			transaction_id int primary key not null,
            amount decimal(4,2),
            transaction_date datetime
);*/

# TO ADD PRIMARY KEY TO ALREADY EXISTING TABLE
/*alter table transactions
add constraint 
primary key(transaction_id);*/

# AUTO INCREMENT ATTRIBUTE
/*create table books(
		book_id int primary key auto_increment,
        amount int,
        book_purchase_date date
);
# alter table books auto_increment = 1000
insert into books(amount, book_purchase_date)
values (460, "2026-09-28");
select * from books;*/


# HOW TO ADD FOREIGN KEY
/* create table Sales (
		Sale_id int primary key auto_increment,
        EmpID int,
        foreign key(EmpID) references employee(EmpID)
);
#alter table Sales add constraint prod_id foreign key(product_ID) references products(product_ID);
select * from Sales; */

# HOW TO CREATE JOINS 
/* select * 
from Sales inner join employee
on Sales.EmpID = employee.EmpID;
select * 
from Sales left join employee
on Sales.EmpID = employee.EmpID;
select * 
from Sales right join employee
on Sales.EmpID = employee.EmpID;

# FULL OUTER JOIN CAN BE IMPLEMENTED BY UNION
select * 
from Sales left join employee
on Sales.EmpID = employee.EmpID
union
select * 
from Sales right join employee
on Sales.EmpID = employee.EmpID; */

# FUNCTIONS - THERE ARE MANY FUNCTIONS BUT HERE ONLY MOST USEFULL ARE EXPLAINED
/* select count(Emp_Salary) as No_of_Employees
from employee;
select avg(Emp_Salary) as Average_Salary
from employee;
select max(Emp_Salary) as Maximum_Salary
from employee;
select min(Emp_Salary) as Minimum_Salary
from employee;
select concat(First_Name, " ", Last_Name) as Full_Name
from Residents; */

# AND, OR, NOT & IN
/* alter table employee
add column Job varchar(50) after Emp_Salary;
update employee
set Job = "Manager"
where EmpID = 5;
select * from employee
where Emp_Salary >= 20000 and Emp_Salary <= 70000;
select * from employee
where Job = "Manager" or Job = "Asst. Manager";
select * from employee
where not EmpID = 5; 
select * from employee
where Emp_Salary in (20000, 50000, 70000); */

# WILD CHARACTERS % and _
/* NOTE : 
          % returns anything that contains data that is sent with it
		  _ returns specific results that contains data that is sent with it and if it contains the requested no of characters
select * from Employee 
where job like "%s_";
select * from Employee 
where job like "_s";
select * from Employee 
where job like "_s%"; */

# ORDER BY CLAUSE
/* select * from employee
order by Emp_Name;
select * from employee
order by Emp_Name desc;
select * from books
order by amount desc, book_purchase_date desc; */

# LIMIT CLAUSE
/* NOTE : x, y -> x is the record after which results are displayed
			-> y are the no of records that will be displayed
select * from employee
limit 2, 3; */

# UNION OPERATOR	
/* NOTE : operator works only for same no of cols in tables 
select * from residents
union 
select * from products; */

# SELF JOINS
/* alter table employee
add supervisor_id int;
update employee
set supervisor_id = 3
where EmpID = 4;
select b.*, a.Emp_Name as "Reports To", a.Job
from employee as a
inner join employee b
where a.EmpID = b.supervisor_id; */

# VIEWS
/* create view Employees as 
select EmpID, Emp_Name, Job
from employee;
select * from Employees;
drop view Employees; */

# INDEX (BTREE DATA STURUCTURE)
/*  Used to find values within a specific col quickly
	MySQL normally searches sequentially
    Longer the colu, more expensive the operation
    UPDATE takes more time, SELECT takes leass time

create index last_name_first_name_idx
on residents(Last_Name, First_Name);
show indexes from residents; */ 

# SUB-QUERIES
/* select EmpID, Emp_Name, Emp_Salary,  
		(select avg(Emp_Salary) from employee) as Avg_Salary 
from Employee;

select EmpID, Emp_Name, Emp_Salary, (select avg(Emp_Salary) from employee) as Avg_Salary
from Employee
where Emp_Salary > (select avg(Emp_Salary) from employee); */

# GROUP BY CLAUSE AND ROLL UP
# NOTE : Group By is always used with aggregate functions to aggregate all rows in all or specific columns. Here having is used instead of where
/* select sum(Order_Amount), Order_Date
from orders
group by Order_Date
having Order_Date = "2026-01-25"; */
# ROLLUP
/* select sum(Order_Amount), Order_Date
from orders
group by Order_Date with rollup; */

# ON DELETE SET NULL -> if a foriegn key gets deleted then replaces data with NULL value
# ON DELETE CASCADE -> if a foriegn key gets deleted then it deletes the entire row
# These can be added as constraints while creating table or using alter table
/* alter table Sales
add constraint sales_ibfk_1
foreign key(EmpID) references employee(EmpID)
on delete set null; 
alter table Sales
add constraint sales_ibfk_1
foreign key(EmpID) references employee(EmpID)
on delete cascade; */

# STORED PROCEDURE -> a query that you use often can be saved and used whenever needed 
# HOW TO CREATE A PROCEDURE
/* Delimiter $$
create procedure Get_Employees()
begin
	select * from employee;
end$$
Delimiter ;
# HOW TO USE PROCEDURE
call Get_Employees();
# HOW TO DROP PROCEDURE
drop procedure Get_Employees; */

# TRIGGERS -> A trigger is a stored program that automatically executes when a specified event occurs on a table.
# NOTE : There are two timings for triggers, before and after. BEFORE executes before data is added in the table and AFTER executes after data is inserted in table
#		 TRIGGERS are used for the three events only: INSERT, UPDATE, DELETE
# HOW TO CREATE A TRIGGER
/* alter table employee
modify column hourly_pay decimal(5,2);
create trigger update_hourly_pay
before update
on employee
for each row 
set new.hourly_pay = new.Emp_Salary/180;
update employee
set Emp_Salary = 100000
where EmpID = 5; */

select * from employee;

# TEMPORARY TABLES
# These are tables that remain only for the time the app is on and gets erased once app closes
/* create temporary table salary_over_50000
select * 
from employee
where Emp_Salary > 50000;

select *
from salary_over_50000; */










