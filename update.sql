 -- Update
select
  *
from
  students;

update
  students
set
  email = 'default@gmail.com'
where
  email is null;

update
  students
set
  email = 'default@gmail.com'
where
  email like 'a%';

update
  students
set
  first_name = 'Nabila Nur',
  age = 25
where
  student_id = 2;

update
  students
set
  grade = 'C'
where
  student_id in (1, 2)