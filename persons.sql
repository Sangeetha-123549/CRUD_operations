Create database persons;
use persons;
create table person(
person_id int primary key,
name varchar(50)
);
create table passport(
passport_id int primary key,
passport_number varchar(20),
person_id int  unique,
foreign key(person_id)
references person(person_id)
);
insert into person  values(1,'sangi'),(2,'bhuvi');
insert into passport  values(1011,'24G01A4381',1),(2,'24G01A4382',2);
select*from person;
select*from passport;

