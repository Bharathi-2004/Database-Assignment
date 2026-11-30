use assgiment1;
create table student1(
student_id int primary key auto_increment,
student_name varchar(30) not null,
email varchar(30) not null,
age tinyint
);
desc student1;

insert into  student1 (student_name,email,age) values("Adhi","adhi123@gnail.com",20),
("naveen","naveen123@gnail.com",19),
("bharathi","par123@gnail.com",22),
("subhi","subhiksha123@gnail.com",20),
("abi","abii123@gnail.com",20);
select * from student1;


create table employee1(
employee_id int primary key auto_increment,
employee_name varchar(30),
email varchar(30) unique,
phoneno bigint unique
);
desc employee1;

-- insert into employee1 (employee_name,email,phoneno) values("Adhi","adhi123@gnail.com",2356788765),
-- ("naveen","naveen123@gnail.com",8272625262),
-- ("bharathi","subhiksha123@gnail.com",7263862738),
-- ("subhi","subhiksha123@gnail.com",6384759573),
-- ("abi","abii123@gnail.com",6384759573);

insert into employee1 (employee_name,email,phoneno) values("Adhi","adhi123@gnail.com",2356788765),
("naveen","naveen123@gnail.com",8272625262),
("bharathi","par123@gnail.com",7263862738),
("subhi","subhiksha123@gnail.com",2062734857),
("abi","abii123@gnail.com",6384759573);

select * from employee1;

create table product1(
product_id int primary key auto_increment,
product_name varchar(20),
price int not null check (price>0),
quantity int not null check (quantity>=0)
);

desc product1;

-- insert into product1 (product_name,price,quantity) values("apple",100,5),
-- ("chips",50,1),
-- ("tomato",0,10),
-- ("jackfruite",400,0),
-- ("biscuit",20,1);

insert into product1 (product_name,price,quantity) values("apple",100,5),
("chips",50,1),
("tomato",80,10),
("jackfruite",400,0),
("biscuit",20,1);

select * from product1;


