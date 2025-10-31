use MYDATABASE

--cluster index

create clustered index idx_employee_id
on employee(id)

--sp_helpindex employee;
drop index idx_employee_id on employee;

select id, name, salary
from employee
where id = 106;

--uncluster index
-- create non-clustered index on salary
create nonclustered index idx_employee_salary
on employee(salary);
drop index idx_employee_salary on employee;

select id, name, salary
from employee
where salary > 50000;

--composite index:is an index created on two or more columns together.
create nonclustered index idx_employee_dept_salary
on employee(dept, salary);

select * from employee
where dept = 'engineer' and salary > 40000;

select * from employee
where dept = 'tester';

--columnstore index: stores data column-wise instead of row-wise

create clustered columnstore index idx_employee
on employee(salary, dept, hire_date);

create nonclustered columnstore index idx_emp_colstore_nonclustered
on employee(salary, dept, hire_date);

select dept, avg(salary) as avg_salary
from employee
group by dept;
  
 --unique index:no two rows in a table have the same value in the indexed column(s)
 create unique clustered index idx_employee_id_unique
on employee(id);

insert into employee (id, name, salary, dept, hire_date)
values (108, 'newperson', 50000, 'tester', '2024-05-05');

drop index idx_employee_id_unique on employee;

create unique nonclustered index idx_employee_name_unique
on employee(name);

insert into employee (id, name, salary, dept, hire_date)
values (108, 'newperson', 50000, 'tester', '2024-05-05');
drop index employee.idx_employee_name_unique;

--filter index:a non-clustered index built on a subset of rows in a table(uses where)
create nonclustered index idx_employee_engineers
on employee(dept, salary)
where dept = 'engineer';

select name, salary
from employee
where dept = 'engineer';
drop index employee.idx_employee_engineers;
