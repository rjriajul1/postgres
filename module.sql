drop table
  employees
drop table
  department
create table
  employees (
    employee_id serial primary key,
    employee_name varchar(50),
    department_id int references department (department_id),
    salary decimal(10, 2),
    hire_date date
  )
  
create table
  department (
    department_id serial primary key,
    department_name varchar(50)
  )
insert into
  department (department_name)
values
  ('HR'),
  ('Marketing'),
  ('Finance'),
  ('IT'),
  ('Sales'),
  ('Engineering'),
  ('Customer Support'),
  ('Administration'),
  ('Research'),
  ('Quality Assurance')
insert into
  employees (employee_name, department_id, salary, hire_date)
values
  ('Rahim Uddin', 1, 62000.00, '2022-04-12'),
  ('Karim Ahmed', 2, 58000.50, '2021-06-30'),
  ('Nusrat Jahan', 3, 72000.75, '2020-12-19'),
  ('Tanvir Hasan', 4, 85000.25, '2019-09-07'),
  ('Farzana Akter', 5, 67000.50, '2020-01-25'),
  ('Shakib Hossain', 6, 54000.00, '2021-11-14'),
  ('Mithila Roy', 7, 76000.75, '2022-03-02'),
  ('Arif Hossain', 8, 69000.00, '2019-05-18'),
  ('Sadia Islam', 9, 73000.50, '2020-07-21'),
  ('Imran Kabir', 10, 81000.75, '2021-02-10'),
  ('Rima Paul', 1, 56000.25, '2022-06-05'),
  ('Hasib Ali', 2, 60000.00, '2019-10-30'),
  ('Tania Mahmud', 3, 78000.50, '2020-08-14'),
  ('Fahim Chowdhury', 4, 72000.75, '2021-03-27'),
  ('Jannat Ara', 5, 65000.00, '2022-01-19'),
  ('Saif Uddin', 6, 83000.25, '2019-12-08'),
  ('Lamia Noor', 7, 70000.50, '2020-04-23'),
  ('Nayeem Sarker', 8, 59000.75, '2021-07-11'),
  ('Anika Roy', 9, 74000.00, '2022-05-29'),
  ('Mehedi Hasan', 10, 88000.50, '2019-06-16')
  
-- INNER JOIN to Retireve Employee and Department Information
select
  *
from
  employees
  inner join department using (department_id)
  
-- Show Department Name with Average Salary
select
  department_name,
  round(avg(salary))
from
  employees
  join department using (department_id)
group by
  department_name
  
-- Count Emplyees in Each Department 
select
  department_name,
  count(*)
from
  department
  join employees using (department_id)
group by
  department_name
  
-- Find the Department name with the Highest Average Salary:
select
  department_name,
  round(avg(salary))
from
  employees
  join department using (department_id)
group by
  department_name
order by
  avg(salary) desc
limit
  1
  
-- Count Employees Hired Each Year
select
  extract(
    year
    from
      hire_date
  ) as per_year,
  count(*)
from
  employees
group by
  per_year