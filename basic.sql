-- DATABASE CREATION & DELETION
-- Create a new database 
-- create database school;

-- drop database school;

-- TABLE CREATION 
-- Create a new table 
create table students (
  id serial,
  name varchar(50),
  age int,
  isActive boolean,
  dob date
)

-- TABLE DELETION & CLEARING
-- Delete (drop) the table permanently
drop table students;


-- Drop + recreate if already exists (safe way)
drop table if exists students;






create table employe (
  id serial,
  name varchar(100),
  age int
  
);


-- Renaming table name
alter table employe rename to employee

-- Add a column 
alter table  employee add column email varchar(50);

-- Drop a column
alter table employee drop column email;

-- Renaming a column 
alter table employee rename column name to userName;

-- Modifying constraint 
alter table employee alter column username type varchar(50);

-- Add constraint
alter table employee alter column email set not null;

-- Drop constraint
alter table employee alter column email drop not null;

-- set default value
insert into employee (username, age, email) values('Jamal', 22, 'jamal@gmail.com')

alter table  employee alter column email set default 'text@gmail.com'

  -- Remove default 
  alter table employee alter column email drop default;

-- Add constraint (table level constraint)
alter table employee add constraint unique_employee_email unique (email);
alter table employee add constraint pk_employee_id primary key(id);

-- Drop constraint (table level constraint)

alter table employee drop constraint unique_employee_email;




-- Primary key (unique identifier)
-- NOT NULL (must have a value)
-- UNIQUE (no duplicate values allowed)
-- CHECK (condition must be true)
-- DEFAULT (auto value if not given)
-- FOREIGN KEY (must exist in another table)

create table students (
  id serial,
  userName varchar(20) not null,
  email varchar(100),
  age smallint check (age >= 18),
  isActive boolean default true,
  primary key(id),
  unique(userName, email)
)


-- drop table students;














