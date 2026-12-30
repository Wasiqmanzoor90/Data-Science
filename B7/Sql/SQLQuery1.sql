--this i commet

/*
Multi
line 
commet
*/

/*
Data Type is a process which tells us which type of data a 
particular variable holds

1.int---stores numerical value
2. char --stores textual data
3. varchar --stores textual data
4. boolean -- true/false
5. float -- point values
6. DateTime  ---stores datetime







Data Definition Language (DDL) is a subset of
SQL commands used to define, modify, and remove the structure of database object

1. CREATE
2. ALTER
3. DROP
4. TRUNCATE


DML (Data Manipulation Language) is the subset of SQL commands used to add, read, update,
and delete the actual data stored inside database tables.


1. insert-- inserting data in table
2. update
3. Delete -- it delets an indivial row
4. Select -- it retreives from databse

*/





Create database ilsdb


drop database ilsdb

use ilsdb











create table Student
(
Roll_no int,
name varchar(30),
class varchar(20)
)



select * from STUDENT


alter table  student
add adress varchar(50)


alter table student
drop column adress







use ilsdb


select * from Student



insert into Student(Roll_no,name,class)
values(1,'wasiq','ist'),(2,'Himu','ist')


update Student
set class = '3rd'
where Roll_no=1


delete from Student
where Roll_no = 1


truncate table student
drop table Student
select * from Student







create table employe
(
id int,
name varchar(30),
salary int,
deptname varchar(30)

)


select * from employe


insert into employe(id,name,salary,deptname)
values
(4,'Rubhaan',40,'Sales'),
(1,'wasiq',100,'CS'),
(2,'hemu',20,'HR'),
(3,'Zayiem',10,'CS'),

(4,'Rubhaan',40,'Sales')


select * from employe
where salary =100

select * from employe
where salary >=40


select * from employe
where id = 1


select name from employe

select * from employe


update employe
set name ='hanan'
where id = 4





/*
Constraints are rules that are applied to a table
1. Primary key --uniquelt identifies each row in table
2. Not null  -- null values are not allowed
3. unique ---dont allow repeated value
4. Default ---pre defined
5. check ---it checks the condition
6. foreig key --stablish relation between two or more tables
*/

drop table employe

use ilsdb

create table employe
(
id int primary key,
Name varchar(30) not null,
email varchar(40) unique,
adress varchar(50) default 'sxr',
age int check(age>=18),
salary int,
pincode int
)





--primary key error
insert into employe(id,name,email,adress,age, salary)
values(1,'wasiq','w@gmail','BLR',41)

--default
insert into employe(id,name,email,age)
values(2,'Ubaid','u@gmail',41)

--unique
insert into employe(id,name,email,age)
values(3,'rubaid','u@gmail',31)


insert into employe(id,name,email,adress)
values(4,'hasiq','h@gmail','BLR')

insert into employe(id,email,adress,age)
values(5,'l@gmail','BLR',41)


insert into employe(id,name,email,adress,age)
values(6,'jasiq','j@gmail',41)

insert into employe(id,name,email,adress,age)
values(8,'wasiq','k@gmail','BLR',11)


insert into employe(id,name)
values(7,'wasiq')
select * from employe


use ilsdb


/*
clasuses
1. from
2. where
3. order by
4. group by
5. top
6. like
7. having
*/

drop table employe

select * from employe
truncate table employe




INSERT INTO employe (id, name, email, adress, age, salary)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Delhi', 25, 35000),
(2, 'Amit Kumar', 'amit@gmail.com', 'Mumbai', 28, 45000),
(3, 'Priya Singh', 'priya@gmail.com', 'Bangalore', 24, 30000),
(4, 'Neha Verma', 'neha@gmail.com', 'Pune', 27, 40000),
(5, 'Arjun Mehta', 'arjun@gmail.com', 'Jaipur', 30, 55000),
(6, 'Sneha Gupta', 'sneha@gmail.com', 'Chandigarh', 26, 38000),
(7, 'Vikram Singh', 'vikram@gmail.com', 'Srinagar', 32, 60000),
(8, 'Anjali Sharma', 'anjali@gmail.com', 'Hyderabad', 23, 28000),
(9, 'Rohit Malhotra', 'rohit@gmail.com', 'Chennai', 29, 50000),
(10, 'Pooja Reddy', 'pooja@gmail.com', 'Kolkata', 25, 32000),
(11, 'Karan Patel', 'karan@gmail.com', 'Ahmedabad', 35, 75000),
(12, 'Simran Kaur', 'simran@gmail.com', 'Amritsar', 31, 65000),
(13, 'Aditya Joshi', 'aditya@gmail.com', 'Dehradun', 22, 25000),
(14, 'Meera Nair', 'meera@gmail.com', 'Kochi', 28, 42000),
(15, 'Sahil Khan', 'sahil@gmail.com', 'Srinagar', 26, 48000),
(16, 'Riya Kapoor', 'riya@gmail.com', 'Noida', 24, 33000),
(17, 'Manish Yadav', 'manish@gmail.com', 'Lucknow', 33, 58000),
(18, 'Divya Iyer', 'divya@gmail.com', 'Mysore', 27, 39000),
(19, 'Farhan Ahmed', 'farhan@gmail.com', 'Jammu', 30, 52000),
(20, 'Tanya Das', 'tanya@gmail.com', 'Bhopal', 29, 46000)

select * from employe


select * from employe



alter table employe
add pincode int


update employe
set pincode = 190001
where id = 1
order by age desc

select * from employe
where id =11


select * from employe
where age>25


select top 2 * from employe
order by age desc

select top 3 * from employe
order by salary desc



select * from employe
where adress = 'Srinagar' and salary > 10000


select * from employe
where adress = 'Srinagar' or salary > 100000


select * from employe
where salary >30000 and salary<=50000

select * from employe
where salary between 30000 and 50000


select * from employe
where name like '%a'

select * from employe
where name like 'k%'



use ilsdb


select adress from employe
group by adress



--Aggegrate
/*
1.sum
2.max
3. min
4. count
5. avg
*/

select adress, count(*) from employe
group by adress


select max(salary) from employe
select AVG(salary) from employe
select min(salary) as minimun_salary from Employe

select * from employe
where adress = 'Srinagar'

select adress,avg(salary) from employe

select age, sum(salary) from employe
group by age


select adress, sum(salary) from employe
group by adress

group by adress


select * from titanic



use ilsdb


select * from employe




select  adress, count(*) from employe
group by adress
having COUNT(*)>1


select  AVG(salary) from employe
where adress = 'delhi'



select adress, AVG(salary) from employe
group by adress
having AVG(salary)>35000

select adress, sum(salary) from employe
group by adress
having sum(salary) >100000


select adress, count(*) as no_employ from employe
group by adress
order by no_employ desc


select AVG(age) from employe


select adress, avg(age) from employe
group by adress
having AVG(age)>27






use op


drop database op
create database school



use school

drop database school

use school


use ilsdb


drop table employe





/*
DDL
1. CREATE
2.  ALTER
3. TRUNCATE
4 DEOP



DML
1. INSERT
2. UPDATE
3 DELETE
4 SELECT





CONSTRAINT :- RULES THAT ARE APPLIED TO A TABLE
1. PRIMARY KEY :- IDENTIFIES EACH ROW IN TABLE 
2. NOT NULL:- NULL VALUES ARE NOT ALLOWED
3. UNIQUE :- IT DOESNT ALLOW DUPLICATE VALUES
4. DEFAULT :-PRE DEFINED
5. FOREIGN KEY:- IT ESTABLISH REALTION BETWEEN TWO TABLE
6. CHECK:- IT CHECK THE CONDITION









CLAUSES 
1.FROM
2. WHERE
3. ORDER BY 
4. GROUP BY  
5. TOP 1,2,3
6. LIKE
7. HAVING


AGGEREGATE
1.COUNT
2. SUM
3. AVG
4. MIN
5. MAX



OP
AND
OR
BETWEEN
*/













select * from employe





use ilsdb


select * from employe

drop table employe




create table department
(

Deptid int primary key,
Deptname varchar(30),
DeptLocation varchar(40)
)


select * from department


create table employe
(
empid int primary key,
name varchar(30),
salary int,
age int,
Deptid int,
foreign key(Deptid) references department(Deptid)

)



select * from employe



insert into department(deptid,deptname,DeptLocation)
values(100,'IT','SXR'),(101,'SALES','BLR'),(102,'HR','DEL')











SELECT * FROM department



INSERT INTO employe (empid, name, salary, age, Deptid)
VALUES
(1, 'Wasiq', 45000, 22, 100),
(2, 'Rahul', 35000, 24, 101),
(3, 'Amit', 50000, 28, 102),
(4, 'Priya', 42000, 25, 100),
(5, 'Neha', 38000, 23, 101),
(6, 'Arjun', 60000, 30, 102),
(7, 'Rohit', 32000, 22, 100),
(8, 'Anjali', 55000, 27, 101),
(9, 'Vikram', 48000, 29, 102),
(10, 'Sneha', 40000, 24, 100),
(11, 'Karan', 65000, 32, 101),
(12, 'Pooja', 37000, 23, 102),
(13, 'Aditya', 52000, 26, 100),
(14, 'Simran', 44000, 25, 101),
(15, 'Manish', 39000, 27, 102),
(16, 'Kavita', 58000, 31, 100),
(17, 'Sahil', 33000, 22, 101),
(18, 'Ishita', 47000, 26, 102),
(19, 'Deepak', 62000, 33, 100),
(20, 'Mehak', 41000, 24, 101),
(21, 'Farhan', 53000, 28, 102),
(22, 'Ayesha', 36000, 23, 100),
(23, 'Nikhil', 49000, 29, 101),
(24, 'Tanya', 43000, 25, 102),
(25, 'Harsh', 57000, 30, 100),
(26, 'Zoya', 34000, 22, 101),
(27, 'Mohit', 51000, 27, 102),
(28, 'Riya', 46000, 26, 100),
(29, 'Sameer', 61000, 32, 101),
(30, 'Fatima', 39000, 24, 102)







select * from employe


select max(salary) from employe


--second highest salary
select max(salary) from employe
where salary<(select max(salary) from employe)


select avg(salary) from employe


select name, salary from employe
where salary <(select AVG(salary) from employe)


--employes working in same deprtment as wasiq

select * from employe
where deptid = (
select deptid from employe
where name ='wasiq'

)



select * from employe
where deptid =100



use ilsdb





--second largest salary
select max(salary) from employe


select max(salary) from employe
where salary <(select max(salary) from employe)  --65000





select AVG(salary) from employe



select * from employe
where salary<(select AVG(salary) from employe)


--third largest salary

select max(salary) as thirdlargestsalary from employe
where salary<(
select max(salary) from employe
where salary<(select max(salary) from employe)
)
select * from employe




--all employes having same department as wasiq

select * from employe
where Deptid = (

select Deptid from employe
where name = 'wasiq'

)



select deptid , COUNT(*) from employe
group by Deptid


---employes having same salary as wasiq

select * from employe
where salary = (

select salary from employe
where name = 'wasiq'
)



--highest salary in each department


select * from employe e
where salary =(
select max(salary) from employe
where Deptid = e.Deptid

)




use ilsdb


select * from employe e
where  age>(

select AVG(age) from employe
where salary > 30000 and 
e.Deptid=(

select Deptid from employe
where name = 'wasiq'
)
)



use ilsdb





select * from employe
select * from department

insert into employe(empid,name,salary,age)
values(31,'Qurat',10000,21),
(32,'Gazala',20000,29)

insert into department(Deptid,Deptname,DeptLocation)
values(103,'House help','SXR')





--It returns only those column in which condition meets
select e.name, d.deptname from employe e join  department d
on e.Deptid = d.Deptid


--it returns all data from left side of table
select e.name, d.deptname from employe e left join department d
on e.Deptid = d.Deptid

--it returns all data from right side of table
select e.name, d.deptname from employe e right join department d
on e.Deptid = d.Deptid


select e.name, d.deptname from department d left join  employe e
on e.Deptid = d.Deptid



select e.name, d.deptname from department d full outer join  employe e
on e.Deptid = d.Deptid

use ilsdb
insert into employe(empid,name,salary,age)
values(33,'zayeem',10000,21),(34,'suhail',50000,22)


select * from employe

select * from department


--join is used to retrevie data from diffrent tables

--inner join retreive data on basis of condition
select e.name, d.deptname from employe e join department d
on e.Deptid = d.Deptid


--Returns all rows from the left table and matched rows from the right.
select e.name , d.deptname from department d  left join  employe e
on e.Deptid = d.Deptid

--Returns all rows from the right table and matched rows from the left.
select e.name, d.deptname from employe e right join department d
on e.Deptid = d.Deptid


--Returns all rows when a match exists in either table.
select e.name, d.deptname from employe e full outer join department d
on e.Deptid = d.Deptid

select * from department

insert into department(Deptid,Deptname,DeptLocation)
values(104,'Finance','SXR')



use ilsdb


select * from department
select * from employe



--Display employee names, salaries and department names of employees earning more than the company's average salary.

select e.name , e.salary , d.deptname from employe e join  department d
on e.Deptid = d.Deptid where salary>(

select AVG(salary) from employe
)



--Q2. Find employees whose salary is greater than the average salary of their own department.


select e.name, e.salary,d.deptname from employe e join department d
on e.Deptid = d.Deptid
where salary>(

select AVG(e2.salary) from employe e2
where e.Deptid = e2.Deptid

)
select * from department

--Q3. Display employees working in the department with the highest average salary.
select e.name, e.salary,d.deptname from employe e join department d
on e.Deptid = d.Deptid
where e.Deptid = (

select top 1 Deptid
from employe
group by Deptid
order by AVG(salary) desc

)





--Find employees working in the same department as wasiq.


select e.name , d.deptname from employe e join department d
on e.Deptid = d.Deptid
where e.Deptid =
(

select Deptid from employe
where name ='wasiq'

)

select AVG(salary) from employe
where Deptid = 102


use ilsdb



--SQL window functions perform calculations across a set of rows related to the current
--row without collapsing the rows into a single output. 



select * from employe
update employe
set salary =61000
where empid = 6


select name,AVG(salary) from employe
group by deptid

--uniquely give row number to each row
select * , ROW_NUMBER() over(order by salary desc) as rn
from employe

--skips the iteration
select * , Rank() over(order by salary desc) as rk
from employe

--repaet the ieration
select * , dense_rank() over(order by salary desc) as rk
from employe




select name , salary, deptid,
AVG(salary) over (partition by deptid) as avg_sal
from employe



select name , salary, deptid,
sum(salary) over (partition by deptid) as sum_sal
from employe




select name , salary, deptid,
AVG(salary) over (partition by deptid) as avg_sal,
sum(salary) over (partition by deptid) as sum_sal
from employe



use ilsdb




select deptid, AVG(salary) from employe
group by deptid



select * , ROW_NUMBER() over(order by salary desc) as rn
from employe




select * , rank() over(order by salary desc) as rn
from employe


select * , dense_rank() over(order by salary desc) as rn
from employe



select deptid , avg(salary) from employe
group by Deptid



select name , salary, deptid,
AVG(salary) over (partition by deptid) as avg_sal
from employe




select name , salary, deptid,
sum(salary) over(partition by deptid)  as total_exp,
avg(salary) over(partition by deptid) as avg_sal
from employe

--diifrence between employee salary and department average


select name , salary, deptid,
avg(salary) over(partition by deptid) as avg_sal,
salary -AVG(salary) over(partition by deptid) as diffrence
from employe


--lage gives previous vale
select empid,name, deptid,salary,
lag(salary,1) over (p

artition by deptid order by salary desc) as previous_sal
from employe



--lead give up forward balue
select empid,name, deptid,salary,
lead(salary,1) over (partition by deptid order by salary desc) as next_sal
from employe




use ilsdb
--CTE--
Select * from employe
where empid =1



with allnext as(
select empid,name, deptid,salary,
lead(salary,1) over (partition by deptid order by salary desc) as next_sal
from employe
)
select * from allnext



with id1employ as
(

select * from employe
where empid = 1

)
select * from id1employ




create view windowsq as
(
select empid,name, deptid,salary,
lead(salary,1) over (partition by deptid order by salary desc) as next_sal
from employe
)

















select * from windowsq









update
insert
create
drop
n....




CREATE VIEW secondlar AS
SELECT MAX(salary) AS secondlargest
FROM employe
WHERE salary < (SELECT MAX(salary) FROM employe)








select * from secondlar





alter view secondlar as
SELECT MAX(salary) AS Thirdlargest
FROM employe
WHERE salary < (SELECT MAX(salary) FROM employe
where salary< (SELECT MAX(salary) FROM employe)

)




drop view secondlar







select * from secondlar


create view diifrence as
select name , salary, deptid,
avg(salary) over(partition by deptid) as avg_sal,
salary -AVG(salary) over(partition by deptid) as diffrence
from employe




select * from diifrence



create view high as
select e.name, e.salary,d.deptname from employe e join department d
on e.Deptid = d.Deptid
where e.Deptid = (

select top 1 Deptid
from employe
group by Deptid
order by AVG(salary) desc

)







select * from high





use ilsdb


--Highest salary in each department


select * from employe e
where salary=(
select max(salary) from employe
where Deptid = e.Deptid

)
select * from employe
select * from department


select e.name , d.deptname from employe e join department d
on e.deptid = d.deptid


select max(salary) from employe




select top 1 *from employe
order by salary desc




use ilsdb


--Common table expression(CTE)

with sal as
(


select top 1 *from employe
order by salary desc

)
select * from sal



create view topsal as

select top 1 *from employe
order by salary desc

alter view topsal as

select top 2 *from employe
order by salary desc


drop view topsal


select * from topsal


/*
A stored procedure is a saved, precompiled block of SQL code stored directly inside a 
database that you can execute repeatedly like a function. Instead of rewriting the same 
complex queries over and over, you save the logic once and call it by name.
*/

create procedure gettalldet
as
begin
select * from employe
end


gettalldet


create procedure getemploybyid
@id int
as
begin
select * from employe
where empid = @id
end


getemploybyid @id = 10

getemploybyid 11



create procedure getemploybyname
@name varchar(30)
as
begin
select * from employe
where name = @name
end


getemploybyname 'wasiq'





alter procedure getemploybyname
@id int,
@name varchar(30)
as
begin
select * from employe
where name =@name and empid = @id
end



getemploybyname 11,'wasiq'




create procedure inserdata
@id int,
@name varchar(40),
@salary int,
@age int,
@deptid int
as begin
insert into employe(empid,name,salary,age,Deptid)
values(@id,@name,@salary,@age,@deptid)
end



inserdata 35,'zayeem',1000,21,101


--sql server has its own stored procedure
sp_help 'employe'

sp_tables

sp_rename 'employe' ,'employee'


select * from employee


use ilsdb


--Database  system related stored procedure

sp_helpdb   --display information about database

sp_databases --list available of databases


sp_helpfile  --display database file operation


sp_renamedb 'ilsdb', 'ilsdb1'   --rename database name



--Table relation stored procedure
sp_help --display all the information about database object

sp_tables  --list of tables

sp_columns 'employee'  --display column information

sp_helpindex 'employee'  --dispplay index of an table

sp_helpconstraint 'employee'  --display constraints of an table

sp_depends 'employee'

sp_pkeys 'employee'

sp_fkeys 'Department'


--Server realated sp
sp_helpserver

sp_server_info

sp_who

sp_monitor



--important sp that we should also know
sp_helptext 'getemploybyid'  --display all information about sp and views






create table student
(
id int primary key,
name varchar(30) not null,
email varchar(30) unique,
age int check(age>18),
adress varchar(40) default 'SXR'
)

select * from student

alter table student
drop constraint UQ__student__AB6E6164B536899E

alter table student
drop column 

sp_rename 'student.adress', 'city'

select* from student

sp_helpconstraint 'student'

drop table student







use ilsdb1


--highest salary in each dept


select e.name, e.salary, d.deptname from employee e join department d 
on e.deptid = d.deptid
where e.salary=
(
select MAX(salary) from employee
where Deptid = e.Deptid
)
order by salary desc






select name,salary from employee e
where salary=(
select MAX(salary) from employee
where Deptid = e.Deptid
)


use ilsdb1
select * from employee

insert into employee(empid,name,salary,age,Deptid)
values(38,'Gazal',10000,24,101)


--Trigger is a database object that automatically get executed in response
--Triggers with DML


create trigger inrt_trg
on employee
after insert
as begin
print('yor data inserted sucessfullt')
end




create trigger del_trg
on employee
after delete
as begin
print('This row is deleted sucessfully')
end



delete from employee
where empid = 38


alter trigger inrt_trg
on employee
after update
as begin
print('You updated this row sucessfully')
end

update employee
set name = 'Madeeha'
where empid = 36



drop trigger upd_trg

sp_rename 'inrt_trg','upd_trg'



use ilsdb1


--Transactions
--In SQL Server, a transaction is a group of database operations treated as a
--single, all-or-nothing unit of work. Either every single step in the group succeeds, or none of them happen at all.
/*
COMMIT permanently saves all changes made in the transaction,
while ROLLBACK undoes them and restores the database to its previous state
*/
select * from employee


update employee
set name = 'Faheem'
where empid = 38


create table account
(
acntid int,
holdername varchar(40),
Balance int

)

insert into account values(1,'wasiq',1000),(2,'Madeeha',5000)


select * from account

begin transaction 
begin try
update account set Balance =Balance - 1500 where acntid = 3
--
--
--
--
--
update account set Balance =Balance + 500 where acntid = 2
commit
end try
begin catch
rollback
end catch





use ilsdb1

/*
ACID
In Microsoft SQL Server, ACID stands for Atomicity, Consistency,
Isolation, and Durability—the four core properties that guarantee database transactions 
are processed reliably.

1.A--- ATOMICITY (All or nothing)
2.C---CONSISTENCY (Valid state to valid state)
3.I---ISOLATION (Independent Execution)
4.D---DURABILTY (Permanent Storage)

An index in SQL Server is an on-disk data structure (typically organized
as a B-Tree) associated with a table or view that speeds up data 
retrieval by allowing the database engine to locate rows quickly without scanning the entire tabl
*/




sp_helpindex 'employee'


create  nonclustered index idx_name
on employee(name)

drop index idx_name on employee


