-- sql commands
-- ddl(data defination lanaguage)
-- create database
create database mysqllearnings;
use mysqllearnings;
-- create table
create table user(
id int,
username varchar(20),
age tinyint,
phoneno bigint,
gender char(1),
salary double
);
insert into user values(1,"parthiban",30,9677337956,"M",75000);
insert into user value(2,"suriya",20,8484738383,"M",50000),
(3,"adhi",40,8484788383,"M",55000);
insert into user(id,username,age,salary) values(4,"prem",20,50000),(5,"rahul",25,45000);
rename table user to myuser;
alter table myuser rename column  id to userid;
alter table myuser rename column userid to id;
alter table myuser modify column salary int;
desc myuser;
alter table myuser change column salary `user salary` double;
create database checks;
drop database checks; -- delete data base

