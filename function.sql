create function
  emp_count () returns int language sql as $$
  select count(*) from employees
$$
  
select
  emp_count ();

create function
  delete_emp_id (emp_id int) returns void language sql as $$
  delete from employees where id = emp_id
$$
  
select
  delete_emp_id (1);

-- procedure 
create procedure
  delete_emp_byid (emp_id int) language plpgsql as $$
 begin
  delete from employees where id = emp_id;
  end;
$$
call
  delete_emp_byid (5)
  
create table
  employees (
    id serial primary key,
    name varchar(50),
    department varchar(50),
    salary int
  );

insert into
  employees (name, department, salary)
values
  ('Rahim', 'IT', 50000),
  ('Karim', 'HR', 40000),
  ('Selim', 'IT', 60000),
  ('Jamal', 'Finance', 450000),
  ('Kamal', 'HR', 350000)
drop procedure
  increase_low_salary
  
create procedure
  increase_low_salary(department_name varchar(50)) language plpgsql as $$
  declare
  avg_salary int;
  begin
  -- first step
  select avg(salary) into avg_salary from employees where department = department_name;

  -- second step 
  update employees set salary = salary * 1.1 where department = department_name and salary < avg_salary;
  end;
$$
  
call
  increase_low_salary ('IT')

