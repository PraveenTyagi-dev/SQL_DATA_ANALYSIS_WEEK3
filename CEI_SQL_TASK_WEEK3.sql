use sales_analytics;
-- Objective: 
-- Use Subqueries, CTEs, and Window Functions to analyze sales data from the Superstore dataset. 
-- Tasks 

-- Step 1: Setup Data 
-- 1. data is loaded into database and table is renamed as superstore_raw
select * from superstore_raw;

-- 2.Create these 3 tables from it:  
-- customers  
-- orders  
-- products
create table customers
(customer_id varchar(20) ,
customer_name varchar(50),
segment varchar(30),
country varchar(20),
city varchar(30),
state varchar(50),
postal_code int ,
region varchar (50)
);

 create table orders 
 (
 order_id varchar(50),
 order_date varchar (30),
 ship_date varchar(30),
 ship_mode varchar(30),
 customer_id varchar(30),
 product_id varchar(30),
 sales double,
 quantity int,
 discount double,
 profit double);
 

create table products ( product_id varchar(50) ,
product_name varchar(300),
category varchar(50),
sub_category varchar(50) 
);

-- 3.Insert data into these tables using SELECT DISTINCT.  (data is already given in the superstore dataset)
insert into customers select distinct customer_id,
 customer_name,
 segment,
 country,
 city,
 state,
 postal_code,
 region
 from superstore_raw;  
 
 
 insert into orders 
 select distinct order_id,
 order_date,
 ship_date,
 ship_mode,
 customer_id,
 product_id,
 sales,
 quantity,
 discount,
 profit
 from superstore_raw;

insert into  products 
select distinct product_id,
product_name,
category,
sub_category 
from superstore_raw;

select * from customers ;
select * from orders;
select * from products;
-- Step 2: Perform Required Queries 
-- Write and execute SQL queries for each of the following: 

-- 1.Find all orders where sales are greater than the average sales. (Subquery)  
select * from orders where sales > (select avg(sales) from orders);

-- 2.Find the highest sales order for each customer. (Subquery)  
select o.* from orders o
join ( select customer_id , max(sales) as highest_sales from orders group by customer_id) m
on o.customer_id= m.customer_id and o.sales = m.highest_sales;

-- 3.Calculate total sales for each customer. (CTE)  
with customer_total_sales as (select customer_id,
sum(sales) as total_sales
from orders 
group by customer_id)
select * from customer_total_sales;

-- 4.Find customers whose total sales are above average. (CTE + Subquery)  
with customers_total_sales as (select customer_id,
sum(sales) as total_sales
from orders
group by customer_id) 
select * from customers_total_sales where total_sales > (select avg(total_sales) from customers_total_sales);

-- 5.Rank all customers based on total sales. (Window Function)  
with customers_total_sales as (select customer_id,
sum(sales) as total_sales
from orders
group by customer_id) 
select customer_id ,
total_sales,
dense_rank() over (order by total_sales desc) as customer_rank
from customers_total_sales;

-- 6.Assign row numbers to each order within a customer. (Window Function + PARTITION BY)  
select *,
row_number() over (partition by customer_id order by sales desc) as row_Num
from orders;

-- 7. Display top 3 customers based on total sales. (Window Function)  
with customer_total_sale as
(select customer_id,
max(sales) as total_sale
from orders
group by customer_id)
select * from (select *,
dense_rank() over(order by total_sale desc) as rnk
from customer_total_sale ) x
where x.rnk < 4 ;

-- Step 3: Final Combined Query 
-- Write one final query that shows: 
-- Customer Name  
-- Total Sales  
-- Rank  
-- (Use JOIN + CTE + Window Function together)
with customer_total_sale as
(select customer_id,
max(sales) as total_sale
from orders
group by customer_id)
select distinct cs.customer_name,
c.total_sale,
dense_rank() over(order by c.total_sale desc) as rnk
from customer_total_sale c
join customers cs
on c.customer_id = cs.customer_id ;

-- Mini Project: Customer Sales Insights 
-- Answer the following using SQL: 

-- 1.Who are the top 5 customers?  
with customer_sales as 
(select customer_id,
sum(sales) as total_sales
from orders
group by customer_id)
select distinct c.customer_name,
cs.total_sales 
from customers c
join customer_sales cs
on c.customer_id = cs.customer_id
order by cs.total_sales desc
limit 5;
  
-- 2. Who are the bottom 5 customers?  
with customer_sales as 
(select customer_id,
sum(sales) as total_sales
from orders
group by customer_id)
select distinct c.customer_name,
cs.total_sales 
from customers c
join customer_sales cs
on c.customer_id = cs.customer_id
order by cs.total_sales 
limit 5;

-- 3. Which customers made only one order?  
select c.customer_name ,
count(distinct o.order_id) as total_order 
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_name
having count(distinct o.order_id) =1;

-- 4. Which customers have above-average sales?  
with total_sales as (
select customer_id,
sum(sales) as total_sale
from orders
group by customer_id)
select max(c.customer_name) as customer_name,
ts.total_sale
from customers c
join total_sales ts
on c.customer_id=ts.customer_id
group by ts.customer_id,ts.total_sale
having ts.total_sale > (select avg(total_sale) from total_sales);

-- 5.What is the highest order value per customer? 
select c.customer_name ,
max(o.sales) as highest_order_value
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_name;

 