 -- create table 
CREATE TABLE
  students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) not null,
    last_name VARCHAR(50) not null,
    age INT,
    grade CHAR(2),
    course VARCHAR(50),
    email VARCHAR(100) unique,
    dob DATE,
    blood_group VARCHAR(5),
    country VARCHAR(50)
  );

-- Inserted data 
INSERT INTO
  students (
    first_name,
    last_name,
    age,
    grade,
    course,
    dob,
    blood_group,
    country
  )
VALUES
  (
    'Abdin',
    'Rashid',
    23,
    'B',
    'Software Engineering',
    '2001-09-09',
    'A+',
    'Bangladesh'
  );

-- Using SELECT
select
  *
from
  students;

+
select
  first_name,
  age
from
  students;

-- Column Alias
select
  first_name as "First Name",
  age as user_age
from
  students;

-- Sorting
select
  first_name,
  blood_group,
  country,
  age
from
  students
order by
  student_id desc;

-- Distinct
select distinct
  country
from
  students;

-- Filtering
-- = Operator
-- Select students from the Bangladesh
select
  first_name,
  age,
  course,
  country
from
  students
where
  country = 'China';

-- Select students with "A" grade in physics
select
  *
from
  students
where
  grade = 'A'
  and course = 'Computer Science'
  -- Select students with a specific blood gorup ('A+')
select
  *
from
  students
where
  blood_group = 'A+'
  -- OR Operator
  -- Select students from the China or from Bangladesh
select
  first_name,
  country
from
  students
where
  country = 'China'
  or country = 'Bangladesh'
  -- Select students with a grade of 'A' or 'B' in Computer Science or Software Engineering
select
  first_name,
  grade,
  course
from
  students
where
  (
    grade = 'A'
    or grade = 'B'
  )
  and (
    course = 'Computer Science'
    or course = 'Software Engineering'
  )
  -- AND Operator 
  -- Select students from the Nepal or form Bangladesh and the age is 20
select
  first_name,
  country,
  age
from
  students
where
  (
    country = 'Napal'
    or country = 'Bangladesh'
  )
  and age = 20;

-- Comparison operators 
-- Select stuedents older than 20
select
  *
from
  students
where
  age <= 20
select
  country
from
  students
where
  country != 'Bangladesh'
  -- Select students whose age is between 20 and 22
select
  *
from
  students
where
  age between 21 and 22;

select distinct
  age
from
  students
  -- Select students form Bangladesh , India or Napal
  -- select * from students where country = 'Bangladesh' or country = 'Napal' or country = 'China'
select
  *
from
  students
where
  country in ('Bangladesh', 'Napal', 'China')
  -- Select students whose first name starts with 'A'.
select
  *
from
  students
where
  email like 'A%'
select
  *
from
  students
where
  email Ilike 'a%'
  -- Select students whose last name ends with 'n'.
select
  *
from
  students
where
  last_name like '%n'
  -- NOT 
  -- Select students who are not from Bangladesh.
  -- Select students whose grade is not 'A'.
select
  first_name,
  course,
  age,
  dob,
  country
from
  students
where
  not country = 'China'
select
  first_name,
  course,
  grade,
  age,
  dob,
  country
from
  students
where
  not grade = 'A'