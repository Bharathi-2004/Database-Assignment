select * from myuser;
create table table1(
id int,
username varchar(20),
age tinyint);
start transaction;
insert into table1 values(1,"ram",36),(2,"sam",30);
savepoint s1;
set sql_safe_updates=0;
update table1 set age=20 where id=1;
savepoint s2;
delete from table1  where id=2;
savepoint s3;
rollback to s1;
