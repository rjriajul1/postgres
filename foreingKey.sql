 -- User table
CREATE TABLE
  users (
    id SERIAL PRIMARY KEY,
    userName VARCHAR(25) NOT NULL
  )
  -- Post table
CREATE TABLE
  posts (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    user_id INT references users (id)
  )
  -- insert to data for user table
INSERT INTO
  users (userName)
VALUES
  ('Akash'),
  ('Batash'),
  ('Sagor'),
  ('Nodi')
  -- Inser to data for user post table
INSERT INTO
  posts (title, user_id)
VALUES
  ('Enjoying a sunny day with Akash!', 2),
  ('Batash just shared an amazing recipe', 1),
  ('Exploring adventures wiht Sagor.', 4),
  ('Nodi''s wisdom always leaves me inspired.', 4)
select
  *
from
  posts
where
  user_id = 4
select
  *
from
  posts as p 
  inner join users as u on p.user_id = u.id
-- right join left join full join = outer 
INSERT INTO
  posts (title)
VALUES
  ('Enjoying a sunny day with Akash!')