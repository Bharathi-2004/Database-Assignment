create database assgiment1;
use assgiment1;
create table student(
id int,
name varchar(15),
age tinyint,
department varchar(15),
mark int
);
insert into student value(1,"adhi",22,"data science",95),
(2,"suriya",24,"full stack",95),
(3,"naveen",20,"full stack",95),
(4,"aaksh",20,"data analyst",95),
(5,"kalai",21,"networking",95);
select * from student;
set sql_safe_updates=0;
update student set mark=60 where id in (1,3);
delete from student where id=5;
select * from student where mark>=80;
create table employe (
emp_id int,
emp_name varchar(15),
salary double,
department varchar(15),
city varchar(30)
);
insert into employe values (1,"ram",30000,"Production","chennai"),
(2,"sam",35000,"Production","mumbai"),
(3,"abi",28000,"maintenance","chennai"),
(4,"subhi",26000,"maintenance","trichy"),
(5,"bharathi",32000,"management","trichy");
select * from employe;
set sql_safe_updates=0;
update employe set salary=40000 where emp_id=4;
delete from employe where city="chennai";
select emp_id, emp_name, salary from employe where salary<=35000;

create table product (
product_id int,
product_name varchar(15),
price double,
quantity varchar(10),
category varchar(30)
);
insert into product values (1,"apple",120,"1 kg","fruits"),
(2,"tomato",40,"1 kg","vegetables"),
(3,"chips",50,"1 peacket","snacks"),
(4,"mango",80,"1 kg","fruits"),
(5,"onion",120,"1 kg","vegetables");
select * from product;
set sql_safe_updates=0;
update product set price = price+20 where category="vegetables";
delete from product where product_id=3;
select * from product where price>=100;








