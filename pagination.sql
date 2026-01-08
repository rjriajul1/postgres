-- limit , offset
select * from students limit 3

select
  *
from
  students
where
  country in ('Bangladesh', 'Napal', 'China') limit 5

select * from students limit 5 offset 5 * 0
select * from students limit 5 offset 5 * 1
select * from students limit 5 offset 5 * 2



