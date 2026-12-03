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
salary int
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

