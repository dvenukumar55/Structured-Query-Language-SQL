use MYDATABASE

alter table employee
add hire_date date;
update employee set hire_date = '2024-01-10' where id = 108;
update employee set hire_date = '2024-01-25' where id = 102;
update employee set hire_date = '2024-02-15' where id = 103;
update employee set hire_date = '2024-02-25' where id = 104;
update employee set hire_date = '2024-03-10' where id = 105;


select * from employee
select * from employee2
select * from college
select * from marks
select * from students
select * from persons

-- row number():assigns a unique sequential number to each row, starting from 1, based on the order specified in the over() clause.
select 
  id,
  clgname,
  row_number() over (order by clgname) as row_num
from college;

select 
  dept,
  name,
  salary,
  row_number() over (partition by dept order by salary desc) as row_num
from employee;

--rank():assigns a rank number to each row based on an order by condition
select 
  name,
  salary,
  rank() over (order by salary desc) as salary_rank
from employee;

select *
from (
  select 
    dept,
    name,
    salary,
    rank() over (partition by dept order by salary desc) as rnk
  from employee
) t
where rnk <= 2;
--dense rank():assigns rank numbers without skipping any ranks when there are ties.
--rank():assigns a rank number to each row based on an order by condition
select 
  name,
  salary,
  dense_rank() over (order by salary desc) as salary_rank
from employee;

select *
from (
  select 
    name,
    salary,
    dense_rank() over (order by salary desc) as rnk
  from employee
) t
where rnk <= 2;

--top N analysis(row number)
select *
from (
  select 
    dept,
    name,
    salary,
    row_number() over (partition by dept order by salary desc) as rn
  from employee
) t
where rn = 1;
--bottom N analysis-row number
select *
from (
  select 
    name,
    salary,
    row_number() over (order by salary asc) as rn
  from employee
) t
where rn <= 2;
--ntile():divides the ordered result set into N groups and assigns each row a bucket number 
select
  name,
  salary,
  ntile(2) over (order by salary desc) as salary_quartile
from employee;
--cume dist():stands for Cumulative Distribution
--cume_dist()=number of rows with value ≤ current row value​/total rows
select 
  name,
  salary,
  round(cume_dist() over (order by salary), 2) as cume_distribution
from employee;
--percent rank():calculates the relative rank of a row within a result set
--percent_rank()=(rank of current row−1)​/(total rows−1)
select 
  name,
  salary,
  round(percent_rank() over (order by salary), 2) as percent_rank
from employee;
--min & max
select 
    dept,
    name,
    salary,
    min(salary) over(partition by dept) as min_salary
from employee;select 
    dept,
    name,
    salary,
    max(salary) over(partition by dept) as max_salary
from employee;

--first value():
select 
    format(hire_date, 'yyyy-MM') as month,
    name,
    salary,
    first_value(salary) over(
        partition by format(hire_date, 'yyyy-MM')
        order by hire_date
    ) as first_salary_per_month
from employee
order by month;
--last value():
select 
    format(hire_date, 'yyyy-MM') as month,
    name,
    salary,
    last_value(salary) over(
        partition by format(hire_date, 'yyyy-MM')
        order by hire_date
        rows between unbounded preceding and unbounded following
    ) as last_salary_per_month
from employee
order by month;