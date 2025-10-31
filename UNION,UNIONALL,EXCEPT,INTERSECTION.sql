use MYDATABASE

create table employee2(id int,name varchar(15),
salary varchar(10),dept varchar(10));

insert into  employee2 values(108,'venu','100000',null);
insert into  employee2 values(106,'shankar','40000','engineer');
insert into  employee2 values(128,'pradeep','10000','tester');

select * from employee2

select name,salary from  employee
union
select name,salary from employee2

select name,salary from  employee
union all
select name,salary from employee2

select name,salary from  employee
except
select name,salary from employee2

select name,salary from  employee
intersect
select name,salary from employee2