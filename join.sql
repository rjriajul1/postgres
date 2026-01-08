create table employees (
  emp_id int,
  emp_name varchar(50),
  dept_id int
);

create table departments (
  dept_id int,
  dept_name varchar(50)
)

insert into employees values(1, 'John Doe', 101);
insert into employees values(2, 'Jane Smith', 102);

insert into departments values(101, 'Human Resources');
insert into departments values(102, 'Marketing');

select * from employees;
select * from departments;

-- cross join
select * from employees cross join departments;

-- natural
select * from employees natural join departments;





-- You can run this script directly to see how data is queried in this database.
-- Press "ctrl/cmd+enter" to run the query and see the results. Yum.

SELECT
    cheeses.name AS Cheese,
    cheeses.cheese_type AS Type,
    cheeses.description AS Description,
    countries.name AS OriginCountry
FROM
    cheeses
JOIN
    countries ON cheeses.origin_country_id = countries.id;


-- Other stuff to try:
-- <= Double click tables to view (and edit!) their data
-- <= Right click a table and click 'Export to file' to make a CSV
-- <= Click the <> Icon in the right sidebar to see saved queries

-- Links:
-- Beekeeper Studio Docs: https://docs.beekeeperstudio.io
-- Website: https://beekeeperstudio.io






