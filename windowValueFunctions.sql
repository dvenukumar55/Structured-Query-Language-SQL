use MYDATABASE
--subquery
--from clause
select 
    e.name,
    e.dept,
    e.salary
from employee e
join (
    select dept, avg(salary) as avg_salary
    from employee
    group by dept
) d
on e.dept = d.dept
where e.salary > d.avg_salary;
--select clause
select 
    name,
    dept,
    salary,
    (select avg(salary) from employee) as overall_avg_salary
from employee;
--join  clause
select 
    e.name,
    e.dept,
    e.salary,
    d.avg_salary
from employee e
join (
    select dept, avg(salary) as avg_salary
    from employee
    group by dept
) d
on e.dept = d.dept;
--where clause
select name, salary
from employee
where salary > (select avg(salary) from employee);
--in operator
select name, dept, salary
from employee
where dept in ('engineer', 'tester');
--any,all operators
select name, salary
from employee
where salary > any (
    select salary from employee where dept = 'tester'
);


select name, salary
from employee
where salary > all (
    select salary from employee where dept = 'tester'
);
--exist operator
select name, salary, dept
from employee e
where exists (
    select 1
    from college c
    where c.id = e.id
);
select name, salary, dept
from employee e
where not exists (
    select 1
    from college c
    where c.id = e.id
);
--CTE common table expression

--standalone cte:A Standalone CTE means you use the CTE by itself, not nested inside a larger query or joined with others.
with dept_avg as (
    select 
        dept, 
        avg(salary) as avg_salary
    from employee
    where dept is not null
    group by dept
)
select * from dept_avg;

--multiple cte:you define more than one temporary result set in a single query
with 
high_salary as (
    select id, name, salary, dept
    from employee
    where salary > 30000
),
dept_avg as (
    select dept, avg(salary) as avg_salary
    from employee
    where dept is not null
    group by dept
)
select h.name, h.salary, h.dept, d.avg_salary
from high_salary h
join dept_avg d on h.dept = d.dept;

--nested cte:e CTE uses another CTE inside it.
with cte1 as (
    select dept, name, salary,
           rank() over(partition by dept order by salary desc) as rnk
    from employee
),
cte2 as (
    select *
    from cte1
    where rnk <= 2
)
select * from cte2;

--recursive cte:is a CTE that refers to itself.
with recursive cte as (
    select id, name, salary, 1 as level
    from employee
    where id = 106

    union all

    select e.id, e.name, e.salary
    from employee e
    join cte e on e.id = e.id + 1
    where e.id <= 110
)
select * from cte;

--VIEWS
--View in SQL is a virtual table — it doesn’t store data physically
create view emp_details as
select name, dept, salary
from employee;
select * from emp_details;

create or alter view emp_details as
select name, salary
from employee
where salary > 20000;

drop view emp_details;

--usecases:
--hide complexity
--data security
--flexibility& dynamic
--multple langauges
--virtual marts
