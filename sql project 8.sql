/***SQL (MySQL):** DDL, DML, SELECT Queries,Filtering, Sorting, 
 GROUP BY, HAVING, Aggregate Functions, Joins (INNER, LEFT, RIGHT, CROSS), 
 Subqueries, CTEs, CASE Statements, String Functions, Date Functions,
 Numeric Functions, NULL Handling, UNION ALL, Window Functions, Views, Stored Procedures. */



create database food_delivery;
use food_delivery;
show tables ;

select*from customers limit 3;
describe customers;

alter table customers 
modify customer_id varchar(20),
modify customer_name varchar(20),
modify email varchar(50),
modify phone varchar(15),
modify city varchar(20),
modify signup_date date,
modify customer_segment varchar(50),
modify gender varchar(50);

select*from deliveries limit 3; 

alter table deliveries
modify delivery_id varchar(30),
modify order_id varchar(30),
modify rider_id varchar(30),
modify pickup_timestamp timestamp, 
modify delivery_timestamp timestamp,
modify distance_km double, 
modify estimated_delivery_mins int, 
modify actual_delivery_mins int,
modify sla_status varchar(30),
modify weather_condition varchar(30),
modify traffic_level varchar(30),
modify delivery_rating double;

select*from order_items limit 3;
alter table order_items
modify order_item_id varchar(30), 
modify order_id varchar(30);

select*from orders limit 3; 

alter table orders
modify order_id varchar(30),
modify customer_id varchar(30),
modify restaurant_id varchar(30),
modify rider_id varchar(30),
modify order_date date,
modify order_time time,
modify order_timestamp timestamp, 
modify order_status varchar(30),
modify cancellation_reason varchar(50);

select*from payments limit 2;

alter table payments
modify payment_id varchar(30), 
modify order_id varchar(30), 
modify payment_method varchar(30), 
modify payment_status varchar(30), 
modify amount_paid double,
modify payment_timestamp timestamp;

select*from restaurants limit 2;

alter table restaurants
modify restaurant_id varchar(30),
modify restaurant_name varchar(30),
modify city text,
modify cuisine_type varchar(30);

select*from riders limit 2; 

alter table riders
drop column order_id;

alter table riders
modify rider_id varchar(30),
modify joining_date date;

# joins table 
select customers.customer_name, orders.total_amount, orders.order_date
from customers
join orders
on customers.customer_id=orders.customer_id;

# left join 
SELECT 
    customers.customer_name,
    orders.total_amount,
    orders.order_date
FROM 
customers
		 left join orders 
        on customers.customer_id= orders.customer_id
           where customers.customer_name ='Pooja Sharma';
    # right join       
SELECT 
    customers.customer_name,
    orders.total_amount,
    orders.order_date
FROM 
	customers
right join orders 
on customers.customer_id= orders.customer_id   
where orders.total_amount < 1000 ;
           
     -- cross join --
select 
	customers.customer_id,
	order_items.item_name,
    order_items.total_price 
from customers
cross join order_items;

-- cross join ---
SELECT 
    customers.customer_name,
    orders.total_amount,
    orders.order_date
FROM orders 
cross join customers
where orders.total_amount < 1000;

-- case statement --
select
customers.customer_name,
    orders.total_amount,
    orders.order_date,
CASE
	when total_amount >=500 then 'high'
	when total_amount >=300 then 'medium'
    else 'low'
    end category
    from orders
    join customers;
    
    select customers.customer_name ,
restaurants. restaurant_name,
restaurants. rating,
case
when customers.customer_name = 4.8 then 'high'
when customers.customer_name = 3.7 then  'okay'
else 'bad' 
end  rating
from customers
join restaurants;

select 
count(orders.order_status) as count_of_status,
 order_status,
case
 when order_status = 'delivered' then 'done'
 else 'bad'
 end as result 
 from orders
group by order_status;
    
    -- case wid sum --
    select
    sum(
CASE
	when orders.total_amount then orders.total_amount
    else 'low'
    end ) cate
  from orders;
  
  select*from orders;
  
  -- CTE with join and where --
  with cte as(
  select 
  customers.customer_name,
  customers.city,
  orders.order_id
  from customers
  join orders
  on customers.customer_id = customers.customer_id 
    where customers.customer_name='Pooja sharma'
  )  select*from cte;
  
  -- case with join & where filter --
  select
  customers.customer_name,
  orders.order_id,
  orders.subtotal_amount,
 case  
  when orders.subtotal_amount >= 500 then 'high'
   when orders.subtotal_amount <= 500 then'low'
   else 'nothing'
   end category
   from customers
   join orders
   on customers.customer_id = customers.customer_id 
     where customers.customer_name='Naveen Chopra';
     
     -- CTE with join & case --
     
	with cte as(
    select 
    customers.customer_name,
	customers.customer_id,
    orders.order_status,
    
    case
    when orders.order_status='delivered' then 'pass'
    when orders.order_status='cancelled' then 'fail'
    else'nothing'
    end method
    from customers
    join orders
    on customers.customer_id = customers.customer_id 
    )select*from cte;
     

with cte as(
select order_id,
order_date,
order_status,

case

when order_status = 'delivered' then 'pass'
else 'noobject'
end 'result'
from orders
) select*from cte;  

with cte as(
select 
customers.customer_name,
customers.gender,
orders.order_id
from customers
join orders
on customers.customer_id = customers.customer_id 
)
select*from cte;

with cte as(
select 
customers.customer_name,
customers.gender,
customers.phone,
 case
 when gender = 'male' then 'king'
 when gender = 'female' then 'queen'
 else 'unknown'
 end as result
 from customers
 )
 select*from cte;
 
 -- inside cte --
 
 with cte as(
 
 select 
 customers.gender,
 customers.city,
 rider_name
   from customers
   join riders
   on customer_id = customer_id
   ),
    cte2 as(
   select customers.gender,
    riders.city,
    case
   when gender = 'male' then 'king'
   when gender = 'female' then 'queen'
   else ' unknown'
   end  result
    from customers
	cross join riders
    group by gender,city
    )
    select*from cte2;
    
    with cte as(
select
restaurant_id,
rider_id,
rider_name
from restaurants
group by restaurant_id,rider_id,rider_name
),
cte2 as(
SELECT DISTINCT
        rider_id,
        rider_name
    FROM riders
    )
select*
from cte2;

with cte as (
select
customer_Id,
sum(subtotal_amount) as total_revenue
from orders
group by customer_id
)
select*
from cte;

with cte as(
select 
payment_status,
sum(amount_paid) as sum_of_paid
from payments
group by payment_status
)
select*from cte;

with cte as(
select 
sum(amount_paid),
payment_method
from payments
group by payment_method
)
select*from cte;

with cte as(
select 
customer_id,
count(order_id) as total_orders
from orders
group by customer_Id
),
cte2 as (
select 
customers.customer_name,
cte.customer_id,
cte.total_orders
from customers
cross join cte
on customers.customer_id = cte.customer_id
)
select*from cte2;


  -- subquery --
  use food_delivery;
  
select*
from customers
where customer_id IN (
select customer_id 
from orders);
    
  select*
from orders
where subtotal_amount >( 
select avg(subtotal_amount) as avrg
from orders);  
  
  select*
from orders 
where subtotal_amount<(
select avg (subtotal_amount)
from orders);

select *
from orders
where subtotal_amount =(
select avg (subtotal_amount)
from orders);

# subqueries using ANY, ALL
select*
from orders
where subtotal_amount > ANY (
select subtotal_amount
from orders
where order_status = 'delivered');


select*
from orders
where subtotal_amount > ALL (
select subtotal_amount
from orders
where order_status = 'delivered');

-- correlated query--
select*
from orders as o
where subtotal_amount >(
select AVG(subtotal_amount)
from orders
where customer_id = o. customer_id
);

-- subqueries on EXISTS--
select*
from customers as c
where exists(
select 1 
from orders as o
where o. customer_id = c.customer_id
);

select*
from customers as c
where not exists(
select 1
from orders as o 
where o. customer_id = c. customer_id);

-- subqueries in single row--
select*
from orders
where subtotal_amount >(
select
avg(subtotal_amount) as avgamt
from orders);

select*
from orders 
where customer_id IN (
select
customer_name
from customers);

-- multiple subquery--
select
order_id,
customer_id,
 order_status
from orders 
where (customer_id , order_id) in(
select customer_id,
order_id
from orders
where order_status = 'delivered'
);

-- ** nested subquery**--
select*
from customers
where customer_id  in(
select customer_id
from orders
where subtotal_amount >(
select avg(subtotal_amount)
from orders
)
);

-- select in subquery--
select
customer_id,
subtotal_amount,
(select avg(subtotal_amount) from orders) as avg_amount
from orders;

-- from in sub bquery--
select*
from(
select customer_id, avg(subtotal_amount)as avgamount
from orders
group by customer_id
) as customer_summary;

-- having in subquery--
select customer_id, avg(subtotal_amount) as avgamt
from orders
group by customer_id
having avg(subtotal_amount) > (
select avg(subtotal_amount) 
from orders);

  
  -- window function --
-- over() is used to calculate a group of rows in there individual rows
-- ex: group: combines rows & over(): keeps all calculation in individual row  
  
  
  select
order_id,
customer_id,
subtotal_amount,
sum(subtotal_amount) over() as total_revenue
from orders;

select 
rider_id,
rider_name,
city,
sum(amount_paid) over(
partition by city ) as revenue
from riders
cross join payments;

alter table riders
drop column order_id;

use food_delivery;


# windows using functions--
-- partition : divides rows into seprate groups based on col ad keeps individual rows

select
order_id,
customer_ID,
subtotal_amount,
sum(subtotal_amount)over (
partition by customer_id ) as total_revenue
from orders;

-- ** windows using order by**--
-- running total--

select
customers.customer_name,
customers.customer_id,
orders.order_id,
sum(subtotal_amount) over(
partition by customer_name
order by order_id ) as result
from customers
join orders
on customers.customer_id = orders.customer_id;

select 
riders.city,
restaurants.cost_for_two,
row_number() over(
order by cost_for_two desc ) as result
from riders
cross join restaurants;

select
order_id,
customer_id,
subtotal_amount,
row_number() over(
partition by  customer_id
order by order_id
)as order_number
from orders; 
  
-- rank in window function --

select
order_id,
customer_id,
subtotal_amount,
rank() over(
partition by customer_id
order by subtotal_amount desc
)as ranking
from orders;
 
 -- rank and cross join in window func --
select
customer_name,
amount_paid,
order_id,
rank() over(
partition by customer_name
order by amount_paid desc ) as ranking
from customers
cross join payments;

-- dense rank in window--
select
order_id,
customer_id,
subtotal_amount,
dense_rank() over(
partition by customer_id
order by subtotal_amount  desc
)as dense_ranking
from orders;

select 
order_id,
item_name,
total_price,
dense_rank() over(
partition by item_name
order by total_price desc ) as dens_rank
from order_items;

 
-- ** LAG in windows: used to access the previous row **--
select
order_id,
customer_id,
subtotal_amount,
lag(subtotal_amount) over(
partition by customer_id
order by order_id 
)as previous_order_amt
from orders;

select 
order_date,
total_amount,
lag(total_amount)over (
partition by total_amount
order by order_date ) as previous_amt
from orders;

-- ** LEAD in window: used to access the forward row** --
select
order_id,
customer_id,
subtotal_amount,
lead(subtotal_amount) over(
partition by customer_id
order by order_id
)as forward_order_amt
from orders;

select 
customer_id,
order_date,
subtotal_amount,
lead(subtotal_amount)over(
partition by customer_id
order by order_date ) as forward_amt
from orders;

-- ** FIRST_VALUE in window** --
select
order_id,
customer_id,
subtotal_amount,
first_value(subtotal_amount) over(
partition by customer_id
order by order_id
)as 1st_value
from orders;

-- last vlaue in window-- 
-- * using: rows btw unbounded preceding 
-- and unbounded following --
select 
order_id,
customer_id,
subtotal_amount,
last_value(subtotal_amount) over(
partition by customer_id
order by order_id
rows between unbounded preceding
and unbounded following
)as lastvalues 
from orders; 

  -- aggregate func: ( avg, max, min, count) in windows func--
select 
customer_id,
subtotal_amount,
max(subtotal_amount) over(
partition by customer_id
)as max_amt
from orders;
  
select
customer_id,
subtotal_amount,
min(subtotal_amount) over(
partition by customer_id
)as min_amt
from orders;

select
order_id,
customer_id,
subtotal_amount,
avg(subtotal_amount) over(
partition by customer_id
order by order_id
)as avg_amt
from orders;

select
order_id,
customer_id,
subtotal_amount,
count(subtotal_amount) over(
partition by customer_id
order by order_id
)as count_of_amt
from orders;

select count(subtotal_amount) from orders;

-- ** moving avg rows--
-- means: carries current order, prevoius, before prevoius--
select
customer_id,
subtotal_amount,
avg(subtotal_amount) over(
partition by customer_id
rows between 2 preceding and current row
) as predicting_value
from orders;

-- **RANGE on window function**--
select
order_id,
customer_id,
subtotal_amount,
sum(subtotal_amount) over(
partition by customer_id
order by subtotal_amount
range between unbounded preceding and  current row
) as range_amount
from orders;


-- ** string function**--
select 
upper(customer_name),
lower(customer_name),
length(customer_name)
from customers;

select substring('fooddelivery', 1, 4);
select replace('food delivery', 'food', 'quick');

-- ** date function**--
select 
order_date,
year(order_date) as order_year,
month(order_date)as order_month,
day(order_date) as order_day
from orders;

select datediff('2022-01-30', '2022-01-12'); -- days b/w date
select date_format('2026-12-01', '%w, %d-%m-%y'); -- converts a date into a formatted string --

select
order_id,
date_format(order_date, '%y-%m-%d') as dates
from orders;

select
order_id,
order_date,
curdate() as currentdates
from orders;

select
order_id,
order_date,
now() as presentdate
from orders;

select
order_date,
date_add(order_date, interval 7 day) as add_date -- add a days --
from orders;

select
order_date,
date_sub(order_date, interval 7 day) -- subtract a days --
from orders;

-- ** numeric function**--
select  round(subtotal_amount) as reducethenumber --  nearest value based on the specified decimal places.--
from orders;
select ceil(subtotal_amount)as inte -- returns the smallest integer greater than or equal to the given number --
from orders;
select floor(subtotal_amount) as nondecimal -- returns the largest integer less than or equal to the given number --
from orders;
select abs(subtotal_amount) as postiveNUM -- returns the absolute value of a number. --
from orders;

-- ** NULL function**--
/*-- IFNULL() → Replace NULL.
- COALESCE() → Find the first non-NULL value.
- NULLIF() → Return NULL when values match. */

select
customer_name,
ifnull(city, 'unknown') as city
from customers;

select
customer_name,
coalesce(city, 'unknown') as city #it checks values from left to right and returns the first value that is NOT NULL.
from customers;

select
customer_name,
nullif(city, 'bengaluru') as city
from customers;

/*--------------------------------------------------------------------------------------------------------------------------*/
	-- **** analyzes of all table record****--
/*--------------------------------------------------------------------------------------------------------------------------*/

use food_delivery;

-- called all the tables--
select 
table_name,
column_name,
column_type
from information_schema.columns
where table_schema = 'food_delivery'
order by table_name, ordinal_position;
 
-- saw the total_revenue, total_orders--
select
order_status,
count(order_Id) as total_orders,
sum(subtotal_amount) as total_revenue
from orders
group by order_status
order by total_revenue desc;

# described the number_of_order, total_amount, and highest_range_amt--
select
customers.customer_name,
customers.customer_id,
count(order_id)as numberof_order,
sum(subtotal_amount) as total_amt
from customers
inner join orders
on customers.customer_id = orders.customer_id
group by customers.customer_id, customers. customer_name
order by total_amt desc;

-- restaurants highest revenue , and highest_coustomers_order--
select
restaurant_name,
count(restaurants.restaurant_id)as total_rest,
sum(subtotal_amount)total_amount_per_rest
from restaurants
inner join orders
on restaurants.restaurant_id = orders.restaurant_id
group by restaurants.restaurant_name, restaurants.restaurant_id
order by total_amount_per_rest desc; 

-- rider perforamnce analysis--
select
count(riders.rider_id) as total_riders,
count(orders.order_id) as total_orders,
rider_name,
vehicle_type,
sum(subtotal_amount) as total_revenue
from riders
inner join orders
on riders.rider_id = orders.rider_id
group by riders.rider_name, riders.vehicle_type
order by total_revenue desc;

-- payment analysis--
select*from payments;
select
count(payment_id) as number_of_payments,
payment_method,
payment_status,
sum(amount_paid) as total_revenue
from payments
group by payment_method, payment_status
order by total_revenue desc;

-- best selling food items--
select
sum(total_price)as total_revenue,
item_name,
category,
sum(quantity) as qty_sold
from order_items
group by item_name, category
order by qty_sold;

-- delivery performance analyze--
select*from deliveries;

select
count(delivery_id)as deliveries,
avg(distance_km) as distance,
avg(delivery_rating) as  rating,
sla_status
from deliveries
group by  sla_status
order by deliveries desc;


-- city wise sales analyze--
select
customers.city,
count(order_id) as orders_in_city,
sum(subtotal_amount) as total_revenue
from customers
inner join orders
group by city
order by total_revenue;

-- cuisine performance analyze--
select
restaurants.cuisine_type,
count(order_id) as total_orders,
sum(subtotal_amount) as total_revenue,
avg(rating)
from restaurants
inner join orders
on restaurants.restaurant_id = orders.restaurant_id
group by cuisine_type
order by total_revenue;

-- monthly sales trend analysis--
select
year(order_date) as years,
month (order_date) as months,
count(order_id),
sum(subtotal_amount)
from orders
group by years, months
order by year(order_date) asc, month(order_date)asc; 

use food_delivery;

select 
count(order_id),
sum(subtotal_amount),
order_status
from orders
where subtotal_amount < 100
group by order_status
order by order_status;


-- ==========================================
-- 11. DATA VALIDATION & QUALITY CHECKS
-- ==========================================
-- checks analzying--
-- count of all table--
select 'customers', count(*) as total_records
union all
select 'deliveries', count(*) from deliveries
union all
select 'order_items', count(*) from order_items
union all
select 'orders', count(*) from orders
union all
select 'payments', count(*) from payments
union all
select 'restaurants', count(*) from restaurants
union all 
select 'riders', count(*) from riders;

-- count all non null columns--
SELECT
    COUNT(*) AS total_records,
    COUNT(customer_id) AS available_customer_ids,
    COUNT(customer_name) AS available_customer_names,
    COUNT(city) AS available_cities,
    COUNT(gender) AS available_genders,
    COUNT(signup_date) AS available_signup_dates
FROM customers;

SELECT
   COUNT(*) AS total_records,
    COUNT(restaurant_id) AS available_ids,
    COUNT(restaurant_name) AS available_names,
    COUNT(city) AS available_cities,
    COUNT(cuisine_type) AS available_cuisines
FROM restaurants;

SELECT
    COUNT(rider_id) AS available_ids,
    COUNT(rider_name) AS available_names,
    COUNT(city) AS available_cities,
    COUNT(vehicle_type) AS available_vehicles,
    COUNT(status) AS available_status
FROM riders;

SELECT
    COUNT(order_id) AS available_ids,
    COUNT(customer_id) AS available_customers,
    COUNT(restaurant_id) AS available_restaurants,
    COUNT(order_date) AS available_dates,
    COUNT(order_status) AS available_status,
    COUNT(subtotal_amount) AS available_amounts
FROM orders;


SELECT
    COUNT(*) AS total_records,
    COUNT(order_item_id) AS available_ids,
    COUNT(order_id) AS available_orders,
    COUNT(item_name) AS available_items,
    COUNT(unit_price) AS available_prices,
    COUNT(quantity) AS available_quantities,
    COUNT(total_price) AS available_totals
FROM order_items;


 SELECT
    COUNT(*) AS total_records,
    COUNT(payment_id) AS available_ids,
    COUNT(order_id) AS available_orders,
    COUNT(payment_method) AS available_methods,
    COUNT(payment_status) AS available_status,
    COUNT(amount_paid) AS available_amounts
FROM payments;

SELECT
    COUNT(*) AS total_records,
    COUNT(delivery_id) AS available_ids,
    COUNT(distance_km) AS available_distances,
    COUNT(sla_status) AS available_status,
    COUNT(delivery_rating) AS available_ratings
FROM deliveries;


SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS unique_customer_ids
FROM customers;


SELECT *
FROM customers
WHERE customer_id = 'cust-0001';

select*from customers;

DESCRIBE customers;

SELECT
    customer_id, customer_name, city, gender, signup_date, email,
    customer_segment,
    phone,
    COUNT(*) AS copies
FROM customers
GROUP BY
    customer_id,
    customer_name,
    city,
    gender,
    signup_date,
    email,
    customer_segment,
    phone
HAVING COUNT(*) > 1;

-- checking for duplicates--
SELECT  'customers',customer_id AS duplicate_id, COUNT(*) AS copies
FROM customers AS table_name
GROUP BY customer_id
HAVING COUNT(*) > 1

UNION ALL

SELECT  'restaurants',restaurant_id, COUNT(*)
FROM restaurants
GROUP BY restaurant_id
HAVING COUNT(*) > 1

UNION ALL

SELECT 'riders', rider_id, COUNT(*)
FROM riders
GROUP BY rider_id
HAVING COUNT(*) > 1

UNION ALL

SELECT  'orders',order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1

UNION ALL

SELECT 'order_items',order_item_id, COUNT(*)
FROM order_items
GROUP BY order_item_id
HAVING COUNT(*) > 1

UNION ALL

SELECT  'payments',payment_id, COUNT(*)
FROM payments
GROUP BY payment_id
HAVING COUNT(*) > 1

UNION ALL

SELECT  'delivery',delivery_id, COUNT(*)
FROM deliveries
GROUP BY delivery_id
HAVING COUNT(*) > 1;

select 'customers',count(*) as backup_records
from customers_backup;
show index from customers;

-- verification on duplicates--
select
count(*) as total_records,
count(distinct customer_id) as unique_customer_ids
from customers_clean;

insert into customers_clean
select distinct*
from customers;

select
count(*) total_records,
count(distinct customer_id) as unique_ids
from customers_clean;

SELECT
    customer_id,
    COUNT(*) AS total
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS unmatched_orders
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

DESCRIBE customers;
DESCRIBE orders;

ALTER TABLE orders
MODIFY customer_id VARCHAR(20);

SELECT MAX(LENGTH(customer_id))
FROM orders;

SHOW KEYS FROM customers
WHERE Key_name = 'PRIMARY';

SELECT
    customer_id,
    COUNT(*) AS total
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS null_customer_ids
FROM customers
WHERE customer_id IS NULL;

ALTER TABLE customers
ADD PRIMARY KEY (customer_id);

SELECT COUNT(*) AS unmatched_orders
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SHOW TABLE STATUS
WHERE Name IN ('customers', 'orders');

ALTER TABLE orders
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

SELECT
    table_name,
    column_name,
    constraint_name,
    referenced_table_name,
    referenced_column_name
FROM information_schema.key_column_usage
WHERE referenced_table_name = 'customers'
AND referenced_table_schema = 'food_delivery';

select
table_name,
column_name,
constraint_name
from information_schema.key_column_usage
where referenced_table_name = 'customers'
and referenced_table_schema = 'food_delivery';


select count(*) as unmatched_orders
from orders o
left join customers c
on o.customer_id = c.customer_id
where c.customer_id is null;


/* ---------------------------------------------------------------------------------------------------------------
               VIEWS
-----------------------------------------------------------------------------------------------------------------*/               
USE food_delivery;

CREATE VIEW customer_order_view AS
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
     o.order_id,
    o.order_date,
    o.subtotal_amount,
    o.order_status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;


CREATE VIEW restaurant_revenue_view AS

SELECT
    r.restaurant_id,
    r.restaurant_name,
    r.cuisine_type,
    COUNT(o.order_id) AS total_orders,
    SUM(o.subtotal_amount) AS total_revenue,
    AVG(o.subtotal_amount) AS average_order_value

FROM restaurants r

INNER JOIN orders o
ON r.restaurant_id = o.restaurant_id

GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    r.cuisine_type; 



-- ==========================================
-- 12. STORED PROCEDURES
-- ==========================================
# 1.using orders table

use food_delivery; 

delimiter $$
create procedure get_all_orders()
begin
select*from orders;
end$$
delimiter ;
call  get_all_orders();

# 2. IN parameter
delimiter $$
create procedure get_customer_orders(in p_customer_id varchar(50))
begin
select order_id, customer_id, order_date, subtotal_amount, order_status
from orders
where customer_id = p_customer_id;
end $$
delimiter ; 
call get_customer_orders('cust-0001');

select*from customers;

#3.  out procedure
@ is a sign of out result to show and store
delimiter $$
create procedure get_total_orders(out p_total int)
begin
select count(*)
into P_total
from orders;
end$$
delimiter ;
call get_total_orders(@total);
select @total;

#4. inout procedure, in is input and out is output which displays the modified data
delimiter $$
create procedure increase_amount(
inout p_amount int
)
begin
set p_amount = p_amount + 100;
end $$
delimiter ;
set @amount = 500;
call increase_amount(@amount);
select @amount;

# 5. if-else procedure using IN procedure
delimiter $$
create procedure check_order_amount(
in p_amount decimal(10,2)
)
begin
if p_amount >= 1000 then select 'high value orders' as result;
else
select 'low value order' as result;
end if;
end $$
delimiter ;
call check_order_amount(1500);
call check_order_amount(500);

delimiter $$
create procedure get_customer_spending(in p_customer_id varchar(150))
begin
select customer_id,
sum(subtotal_amount) as total_spending
from orders
where customer_id = p_customer_id
group by customer_id;
end $$
delimiter ;

call get_customer_spending('cust-0009');


USE food_delivery;

DELIMITER $$

CREATE PROCEDURE get_order_performance(
    IN p_start_date DATE,
    IN p_end_date DATE
)
BEGIN

    SELECT
        order_status,
        COUNT(order_id) AS total_orders,
        SUM(subtotal_amount) AS total_revenue,
        AVG(subtotal_amount) AS average_order_value

    FROM orders

    WHERE order_date BETWEEN p_start_date AND p_end_date

    GROUP BY order_status

    ORDER BY total_revenue DESC;

END $$

DELIMITER ;


CALL get_order_performance('2024-05-07', '2024-12-31');

drop procedure get_order_performance;

DELIMITER $$

CREATE PROCEDURE get_order_performance(
    IN p_start_date DATE,
    IN p_end_date DATE
)
BEGIN

    SELECT
        order_status,
        COUNT(order_id) AS total_orders,
        SUM(subtotal_amount) AS total_revenue,
        AVG(subtotal_amount) AS average_order_value

    FROM orders

    WHERE order_date BETWEEN p_start_date AND p_end_date

    GROUP BY order_status

    ORDER BY total_revenue  DESC;

END $$

DELIMITER ;

call get_order_performance('2024-05-07','2024-09-18');

select*from orders;

/*==========================================================================
      FUNCTION
==========================================================================*/

USE food_delivery;

DELIMITER $$

CREATE FUNCTION calculate_discount(
    p_amount DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN

    DECLARE discount DECIMAL(10,2);

    SET discount = p_amount * 0.10;

    RETURN discount;

END $$

DELIMITER ;

SELECT calculate_discount(1000) AS discount;


