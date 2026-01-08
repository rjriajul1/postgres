
-- Scaler functions 
-- upper, lower, concat, length
select concat(first_name,' ', last_name) as "Full Name", first_name, age, country from students;

select length(first_name) as "Full Name", first_name, age, country from students;


-- Aggregate functions
-- avg, max, min, sum, count
select count(*) as avg_age from students

