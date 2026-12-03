use assgiment1;
desc student1;
alter table student1 add column mark int not null;
select * from student1;
SET SQL_SAFE_UPDATES = 0;
update student1 set mark = 90 where student_id=1;
update student1 set mark = 80 where student_id=2;
update student1 set mark = 78 where student_id=3;
update student1 set mark = 98 where student_id=4;
update student1 set mark = 60 where student_id=5;
select sum(mark) from student1;
select avg(mark) from student1;
select max(mark) from student1;
select min(mark) from student1;
select count(student_id) from student1;

select * from employe;
desc employe;
alter table employe add column age tinyint;
insert into employe values(1,"ram",50000,"IT","chennai",23),(4,"suwathi",38000,"IT","chennai",24);
set sql_safe_updates=0;
update employe set age=25 where emp_id in (2,5);
update employe set age=24,emp_id=3 where emp_name="subhi";
select * from employe order by emp_id asc;
select * from employe where salary>35000;
select * from employe where department="it";
select emp_name,age from employe where age between 24 and 30;

select * from product;
insert into product values(3,"chips",50,"1 pack","snacks"),(6,"beetroot",80,"1kg","vegetable");
select * from product order by product_id asc;
select * from product where price<100 and category in ("fruits","vegetable");
select * from product where price>=80 or category in ("fruits","vegetable");
select * from product where price>80 xor category = "fruits";
select * from product where not category = "fruits";
select * from product where category in ("fruits");
select * from product where product_id between 2 and 4;
select * from product where category like "s%";
insert into employe values(6,"ganesh",45000,"HR","chennai",20),
(7,"ramesh",68000,"HR","chennai",28),
(8,"rahul",68000,"Manager","chennai",30),
(9,"sumathi",70000,"Manager","chennai",35),
(10,"saranya",45000,"Testing","chennai",24),
(11,"gohul",30000,"testing","chennai",22);

select * from employe;
select *, row_number() over(order by emp_id asc) as `s.no` from employe;
select *, rank() over(order by salary) as `rank` from employe;
select emp_name,age,salary,department, dense_rank() over(order by age desc) from employe;
select *, sum(salary) over(partition by department) as `Total dep salary` from employe;

create table sales(
sales_id int primary key auto_increment,
emp_name varchar(50) not null,
department varchar(50),
sales_amt tinyint,
sales_date date
);
alter table sales modify sales_amt int;
alter table  modify sales_amt int;
insert into sales (emp_name,department,sales_amt,sales_date) values("suwathi","sales",2000,'2026-10-17'),
("suwathi","sales",459, '2026-11-17'),
("Roja","Billing",3500,'2026-10-15'),
("suwathi","sales",700,'2026-11-07'),
("roja","Billing",600,'2026-10-26'),
("roja","Billing",800,'2026-11-30'),
("Abi","sales",2000,'2026-10-17'),
("subhi","sales",650,'2026-10-29'),
("abi","sales",250,'2026-10-06'),
("suwathi","sales",670,'2026-12-01'),
("subhi","sales",2000,'2026-12-02');

select * from sales;
select *,sum(sales_amt) over(partition by emp_name) as `emp_sales` from sales;
select department,sum(sales_amt) over(partition by department) as `dep_sales` from sales;
select department,sum(sales_amt) as total_sales from sales group by department;
select *,sum(sales_amt) over() from sales;

