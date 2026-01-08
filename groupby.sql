-- Delete 
select first_name, grade from students
select first_name, grade from students where age > 20 and grade = 'B+'
delete from students where age > 20 and grade = 'B+'