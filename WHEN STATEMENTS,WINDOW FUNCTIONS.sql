--case...when...then...end

--fullform
select 
  id,
  clgname,
  case 
    when clgname is null then 'no name'
    when clgname = 'asra' then 'duplicate college'
    else 'unique college'
  end as college_type
from college;

--QUERY form
select 
  id,
  clgname,
  case clgname
    when  null then 'no name'
    when  'asra' then 'duplicate college'
    else 'unique college'
  end as college_type
from college;

--WHEN in conditional aggregation
select
  sum(case when salary >= 80000 then 1 else 0 end) as high_salary_count,
  sum(case when salary between 40000 and 79999 then 1 else 0 end) as medium_salary_count,
  sum(case when salary < 40000 then 1 else 0 end) as low_salary_count
from employee;

--WHEN in handling nulls
select
  sum(case when id is null then 1 else 0 end) as null_ids,
  sum(case when id is not null then 1 else 0 end) as valid_ids
from college;
----------------------------
--aggregate functions
select sum(salary) as total_salary
from employee;

select max(salary) as highest_salary
from employee;

select min(salary) as lowest_salary
from employee;

select avg(salary) as avg_salary
from employee;

select count(*) as total_employees
from employee;

select count(dept) as job_count
from employee;



select 
  count(*) as total_employees,
  sum(salary) as total_salary,
  max(salary) as max_salary,
  min(salary) as min_salary,
  avg(salary) as avg_salary
from employee;


--groupby vs windows functions
select 
  dept,
  avg(salary) as avg_salary
from employee
group by dept;

select 
  name,
  dept,
  salary,
  avg(salary) over (partition by dept) as avg_salary_per_job
from employee;

--partition by(same like group by but not collapses rows)
select 
  name,
  dept,
  salary,
  sum(salary) over (partition by dept) as total_salary_per_job
from employee;

--order by clause using window
/* normal query
select *
from college
order by clgname asc,id desc;
*/
select 
  name,
  dept,
  salary,
  rank() over (partition by dept order by salary desc) as rank_in_job
from employee;

--frame clause with windows
--frame clause defines the subset of rows (called a window frame)
select 
  name,
  salary,
  sum(salary) over (
    order by salary
    rows between unbounded preceding and current row
  ) as running_total
from employee;

select 
  name,
  salary,
  avg(salary) over (
    order by salary
    rows between 2 preceding and 2 following
  ) as avarage
from employee;
--count
select 
  name,
  dept,
  count(*) over (partition by dept) as count_per_job
from employee;

select 
  dept,
  count(case when salary > 30000 then 1 end) over (partition by dept) as high_salary_count
from employee;

--sum
select 
  name,
  dept,
  salary,
  sum(salary) over (partition by dept) as total_salary_per_job
from employee;

select 
  dept,
  sum(case when salary > 30000 then salary else 0 end) over (partition by dept) as sum_high_salary
from employee;

--avg
select 
  name,
  salary,
  avg(salary) over () as overall_avg_salary
from employee;

select 
  dept,
  avg(case when salary > 30000 then salary end) over (partition by dept) as avg_high_salary
from employee;

--max
select 
  name,
  salary,
  max(salary) over () as max_salary_overall
from employee;

select 
  dept,
  max(case when salary > 30000 then salary end) over (partition by dept) as max_high_salary
from employee;

--min
select 
  name,
  salary,
  min(salary) over () as min_salary_overall
from employee;

select 
  dept,
  min(case when salary > 20000 then salary end) over (partition by dept) as min_salary_above_20k
from employee;

--running total:sum of all previous rows (including current row) in an ordered list.
select
  name,
  salary,
  sum(salary) over (
    order by salary
    rows between unbounded preceding and current row
  ) as running_total
from employee;

--rolling total:sum of the current row and a fixed number of previous/future rows.
select
  name,
  salary,
  sum(salary) over (
    order by salary
    rows between 2 preceding and current row
  ) as rolling_total
from employee;

--moving average:average of a fixed number of rows
select
  name,
  salary,
  avg(salary) over (
    order by salary
    rows between 2 preceding and current row
  ) as moving_avg_salary
from employee;

select
  name,
  salary,
  avg(salary) over (
    order by salary
    rows between unbounded preceding and current row
  ) as running_avg
from employee;