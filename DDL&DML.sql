use MYDATABASE

DATA DEFINING LANGUAGES DDL

create table persons(id int not null,names varchar(10) not null,birthday date,phno varchar(12))

SELECT * FROM persons

alter  table persons add phno varchar(15)

alter table persons add address varchar(10)

sp_rename  persons , candidate

alter table persons drop column address

drop table persons

DATA MANIPULATION LANGUAGES DML

create table persons(id int not null,names varchar(10) not null,birthday date,phno varchar(12))

insert into persons values(1,'venu','23may2005','1122334455
insert into persons values(10,'sudheer','18aug2005','1122334455')
insert into persons values(9,'abhi','25dec2005','1122334455')
insert into persons values(4,'pradeep','1jan2004','1122334455')
insert into persons values(7,'loki','7nov2005','1122334455')

select * from persons

insert into persons(id,names,birthday)values(2,'shiva','19feb2005')

update persons set id='2' where names='sudheer';

update persons set id='3' where names='shankar';

update persons set id='4' where names='loki';

update persons set id='5' where names='pradeep';

update persons set id='6' where names='abhi';

update persons set id='11' where names='shiva';

update persons set phno='1234567890'where id=1;

delete from persons where names='shiva'

select * from persons