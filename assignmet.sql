drop table
  bookings
create table
  users (
    user_id serial primary key,
    name varchar(50),
    email varchar(100) unique,
    password varchar(50),
    phone varchar(20),
    role varchar(50) default 'Customer'
  );

create table
  vehicles (
    vehicle_id serial primary key,
    name varchar(100),
    type
      varchar(50),
      model varchar(50),
      registration_number varchar(50) unique,
      rental_price decimal(10, 2),
      status varchar(50) default 'available'
  )
  
create table
  bookings (
    booking_id serial primary key,
    user_id int references users (user_id),
    vehicle_id int references vehicles (vehicle_id),
    start_date date,
    end_date date,
    status varchar(50),
    total_cost decimal(10, 2)
  )

  
insert into
  users (name, email, phone, password, role)
values
  (
    'Alice',
    'alice@example.com',
    '1234567890',
    'weihfa3',
    'Customer'
  ),
  (
    'Bob',
    'bob@example.com',
    '0987654321',
    'g523582334',
    'Admin'
  ),
  (
    'Charlie',
    'charlie@example.com',
    '1122334455',
    'iwehrj32',
    'Customer'
  );

insert into
  vehicles (
    name,
    type
,
      model,
      registration_number,
      rental_price,
      status
  )
values
  (
    'Toyoto Corolla',
    'car',
    '2020',
    'ABC-123',
    50,
    'available'
  ),
  (
    'Honda Civic',
    'car',
    '2021',
    'DEF-456',
    60,
    'rented'
  ),
  (
    'Yamaha R15',
    'bike',
    '2023',
    'GHI-789',
    30,
    'available'
  ),
  (
    'Ford F-150',
    'truck',
    '2020',
    'JKL-012',
    100,
    'maintenance'
  );

insert into
  bookings (
    user_id,
    vehicle_id,
    start_date,
    end_date,
    status,
    total_cost
  )
values
  (
    1,
    2,
    '2023-10-01',
    '2023-10-05',
    'completed',
    240
  ),
  (
    1,
    2,
    '2023-11-01',
    '2023-11-03',
    'completed',
    120
  ),
  (3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
  (1, 1, '2023-12-10', '2023-12-12', 'pending', 100)
  -- query  1
select
  booking_id,
  u.name,
  v.name,
  start_date,
  end_date,
  b.status
from
  bookings as b
  inner join users as u on b.user_id = u.user_id
  inner join vehicles as v on b.vehicle_id = v.vehicle_id
  -- query 2
SELECT
  *
FROM
  vehicles as v
WHERE
  NOT EXISTS (
    SELECT
      1
    FROM
      bookings as b
    WHERE
      b.vehicle_id = v.vehicle_id
  );

-- query 3
select
  *
from
  vehicles
where
  status = 'available'
  and
type
  = 'car'
  -- query 4
select
  v.name as vehicle_name,
  count(*) as total_bookings
from
  vehicles as v
  inner join bookings as b on v.vehicle_id = b.vehicle_id
group by
  v.name
having
  count(*) > 2