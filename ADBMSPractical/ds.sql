create database st1;
use st1;
create table department(deptid int primary key ,
deptname varchar(30),location varchar (30));

create table student(stdrollno int primary key,
stname varchar(30),
age varchar(3) check (age>=18),grade char(1),fees int, check(fees>0),
email varchar(30) unique,
deptid int, constraint fk_dept foreign key (deptid) 
references  department(deptid));

select *from student;
select * from department;

 alter table student add city varchar(30);
 alter table student modify stname varchar(50);

 -- imp :
 create index stn on student(stname);
 create view topstudents as select * from student where grade ="A";
 
 insert into department values(10, 'computer','pune'),
                              (20,'mechanical','mumbai'),
                              (30, 'civil','Nashik');
                              
                              
insert into student values(101,'amit',20,'A',15000,'amit@gmail.com',10,'pune'),
(102,'Rahul',21,'B',12000,'rahul@gmail.com',20,	'Mumbai'),
(103,'Priya',19	,'A',18000,'priya@gmail.com',10	,'Pune'),
(104,'Sneha',22	,'C',10000,'sneha@gmail.com',30,'Nashik'),
(105,'Smith',20,'B',12000,'smith@gmail.com',20,'Mumbai');



select *from student;
select * from department;

update  student set grade = 'A'where stname="Smith";
