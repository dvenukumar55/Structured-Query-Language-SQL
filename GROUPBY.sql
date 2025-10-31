use MYDATABASE

create table employee(id int ,name varchar(15),
salary int,dept varchar(15));

select * from employee

insert into employee values (101,'venu',800000,'developer');

insert into employee values (102,'vinay',50000,'developer');

insert into employee values (103,'venki',40000,'tester');

insert into employee values (104,'himam',500000,'engineer');

insert into employee values (105,'abhi',50000,'analyst');

insert into employee values (106,'shankar',500000,'engiveer');

insert into employee values (101,'venu',800000,'developer');

select * from employee

select dept,sum(salary) as total_salary from employee group by dept;

select dept,sum(salary) as total_salary from employee group by dept having sum(salary)>100000;

select distinct dept from employee

select top 3 * from employee

select top 3* from employee order by salary desc

select top 2* from employee order by salary 