select * from employee

update employee set dept='engineer' where name='shankar'
update employee set salary='40000' where name='shankar'
delete from employee where id=101

select * from employee 
where salary>20000

select * from employee 
where salary<>50000

select * from employee 
where salary<30000

select * from employee 
where salary>20000
and
dept='engineer'

select * from employee 
where salary>20000
or
dept='engineer'

select * from employee 
where not  salary<20000

select * from employee 
where not  salary>20000

select * from employee 
where  salary between 39999 and 50001

select * from employee 
where dept in ('analyst','engineer')

select * from employee 
where dept not in ('analyst','engineer')

select * from employee 
where name like'v%'

select * from employee 
where name like'%i'

select * from employee 
where name like'%a%'

select * from employee 
where name like'__n%'

select * from employee 
where name like'%m__'  