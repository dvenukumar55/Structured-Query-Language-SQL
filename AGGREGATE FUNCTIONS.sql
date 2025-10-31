--ISNULL(expression, replacement_value)
SELECT ISNULL(clgname, 'Unknown') AS college_Name
FROM college;
--replace NULL values with a specified replacement value.
----------------------------------------------
-- COALESCE():return the first non-NULL value from a list of expressions.
SELECT 
  id,
  COALESCE(clgname, 'Not Available') AS CollegeName
FROM college;

SELECT 
    clgname,
  COALESCE(id, 0) AS StudentID
FROM college;
-----------------------------------
CREATE TABLE Marks (
    StudentID INT,
    Marks1 INT,
    Marks2 INT
);

INSERT INTO Marks (StudentID, Marks1, Marks2)
VALUES
(1, 80, 90),
(2, 75, NULL),
(3, NULL, 85),
(4, NULL, NULL);
SELECT * FROM Marks;
---------------------------------------
--handling null in mathematical operations
SELECT 
  StudentID,
  ISNULL(Marks1, 0) + ISNULL(Marks2, 0) AS Total
FROM Marks;

SELECT 
  StudentID,
  COALESCE(Marks1, 0) + COALESCE(Marks2, 0) AS Total
FROM Marks;
------------------------------------------------
--handling nulls in joining tables
SELECT 
  c.ID, 
  c.clgname, 
  ISNULL(e.Name, 'No Employee') AS EmployeeName,
  ISNULL(e.Salary, 0) AS Salary,
  ISNULL(e.dept, 'Not Assigned') AS Job
FROM College c
LEFT JOIN Employee e ON c.ID = e.ID;
----------------------------------------------
--handling nulls in sorting

select * from college
order by clgname asc;

select 
  coalesce(c.id, 0) as college_id,
  coalesce(c.clgname, 'unknown') as college_name,
  coalesce(e.name, 'no employee') as employee_name,
  coalesce(e.salary, 0) as salary,
  coalesce(e.dept, 'not assigned') as job
from college c
full join employee e
  on coalesce(c.id, 0) = coalesce(e.id, 0)
order by 
  case when c.clgname is null then 1 else 0 end,
  c.clgname;
------------------------------------------
--nullif:hides duplicates
select 
  id,
  nullif(clgname, 'asra') as updated_college
from college;
--division by zero
select 
  name,
  salary / nullif(salary, 0) as safe_ratio
from employee;
-----------------------------------------------
--is not null:gives non null values only
select *
from college
where id is not null
and clgname is not null;
----------------------------------------
--nulls in antijoins
select c.id, c.clgname
from college c
left join employee e
on c.id = e.id
where e.id is null;