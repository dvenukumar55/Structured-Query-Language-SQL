use MYDATABASE

--stored procedures
create procedure get_all_employees
as
begin
    select * from employee;
end;
exec get_all_employees;
DROP PROCEDURE get_all_employees;

--stored procedure with input parameter
create procedure get_employees_by_dept
    @dept varchar(50)
as
begin
    select * 
    from employee
    where dept = @dept;
end;
exec get_employees_by_dept @dept = 'engineer';

DROP PROCEDURE get_employees_by_dept;

--stored procedure with multi parameter
create procedure get_emp_by_dept_and_salary
    @dept varchar(50),
    @min_salary int
as
begin
    select name, dept, salary
    from employee
    where dept = @dept and salary >= @min_salary;
end;
exec get_emp_by_dept_and_salary @dept = 'tester', @min_salary = 15000;

DROP PROCEDURE get_emp_by_dept_and_salary;

--insert
create procedure insert_employee
    @id int,
    @name varchar(50),
    @salary int,
    @dept varchar(50),
    @hire_date date
as
begin
    insert into employee (id, name, salary, dept, hire_date)
    values (@id, @name, @salary, @dept, @hire_date);
end;
exec insert_employee 
    @id = 001, 
    @name = 'venukumar', 
    @salary = 250000, 
    @dept = 'CEO',
    @hire_date = '2019-05-23';

DROP PROCEDURE insert_employee ;

--update
create procedure update_salary
    @id int,
    @new_salary int
as
begin
    update employee
    set salary = @new_salary
    where id = @id;
end;
exec update_salary @id = 106, @new_salary = 45000;

DROP PROCEDURE update_salary ;

--delete
create procedure delete_employee
    @id int
as
begin
    delete from employee
    where id = @id;
end;
exec delete_employee @id = 001;

DROP PROCEDURE  delete_employee;

select * from employee;

--if......else.....
create procedure check_employee
    @id int
as
begin
    if exists (select 1 from employee where id = @id)
        print 'Employee found!';
    else
        print 'Employee not found!';
end;
exec check_employee @id = 001;

DROP PROCEDURE check_employee ;


--Error Handling (try... catch...)
create procedure safe_insert_employee
    @id int,
    @name varchar(50),
    @salary int,
    @dept varchar(50),
    @hire_date date
as
begin
    begin try
        insert into employee (id, name, salary, dept, hire_date)
        values (@id, @name, @salary, @dept, @hire_date);

        print 'Employee inserted successfully.';
    end try
    begin catch
        print 'Error while inserting employee:';
        print error_message();
    end catch
end;
exec safe_insert_employee 
    @id = 001, 
    @name = 'venukumar', 
    @salary = 250000, 
    @dept = CEO, 
    @hire_date = '2019-05-23';

 DROP PROCEDURE safe_insert_employee ;

--styling procedure
CREATE PROCEDURE get_employee_details
    @dept NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        id,
        name,
        dept,
        salary
    FROM employee
    WHERE dept = @dept
    ORDER BY salary DESC;
END;
GO
exec get_employee_details;

DROP PROCEDURE get_employee_details ;

--TRIGGERS:A trigger is a special kind of stored procedure that automatically executes when a specific event happens on a table
--after insert..
create table employee_log (
    log_id int identity(1,1) primary key,
    emp_id int,
    name varchar(50),
    action_type varchar(20),
    log_time datetime default getdate()
);

delete employee_log
create trigger trg_after_insert_employee
on employee
after insert
as
begin
    insert into employee_log(emp_id, name, action_type)
    select id, name, 'INSERT'
    from inserted;
end;

insert into employee(id, name, salary, dept, hire_date)
values (120, 'akhil', 30000, 'developer', '2024-03-20');
select * from employee_log;

drop trigger trg_after_insert_employee ;

--after update
create trigger trg_after_update_employee
on employee
after update
as
begin
    insert into employee_log(emp_id, name, action_type)
    select id, name, 'UPDATE'
    from inserted;
end;

update employee set salary = 70000 where id = 109;
select * from employee_log;

drop trigger trg_after_update_employee;

--after delete
create trigger trg_after_delete_employee
on employee
after delete
as
begin
    insert into employee_log(emp_id, name, action_type)
    select id, name, 'DELETE'
    from deleted;
end;

delete from employee where id = 128;
select * from employee_log;

drop trigger trg_after_delete_employee;