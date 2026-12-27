-- ==========================================================
--  ======== E-COMMERCE CUSTOMER ANALYTICS ==================
--  ==========================================================

-- Database creation

Create database ecommerce_analysis;
use ecommerce_analysis;

-- Customer Table

Create table customers (
    customer_id varchar(10) primary key,
    customer_name varchar(100),
    city varchar(60),
    state varchar(60),
    registration_date date,
    acquisition_channel varchar(40)
);

-- Product Table

Create table products (
    product_id varchar(10) primary key,
    product_name varchar(100),
    category varchar(60),
    list_price decimal(10,2)
);

-- Orders Table 

Create table orders (
    order_item_id varchar(12) primary key,
    order_id varchar(10),
    customer_id varchar(10),
    product_id varchar(10),
    order_date date,
    quantity int,
    unit_price decimal(10,2),
    discount_percent int,
    order_status varchar(20),
    payment_method varchar(30),
    order_channel varchar(20),
    foreign key (customer_id) references customers(customer_id),
    foreign key (product_id) references products(product_id)
);


Show tables;

-- Data Verification

Select count(*) from customers;
Select count(*) from orders;
Select count(*) from products;

-- Data Preview
Select *  from customers limit 5;
Select * from products limit 5;
select * from orders limit 5; 

-- Data Exploration
-- check table structure
Describe customers;
Describe products;
Describe orders;

-- Total customers
Select count(*) as total_customers
From customers;

-- Total orders
Select count(distinct order_id) as total_orders
From orders;

 -- Total products
Select count(*) as total_products
From products;

-- Highest product price
Select max(list_price) as highest_product_price
From products;

-- Lowest product price
Select min(list_price) as lowest_product_price
From products;

-- Data cleaning


-- Check missing values in customers

Select *
From customers
Where city is null
Or acquisition_channel is null;

-- Check missing values in products
Select *
From products
Where product_name is null
Or category is null
Or list_price is null;


-- Check missing values in orders
Select *
From orders
Where payment_method is null
Or order_date is null
Or quantity is null
Or unit_price is null;

-- Check duplicates in customers
Select customer_id, count(*)
From customers
Group by customer_id
Having count(*) > 1;


-- Check duplicates in products
Select product_id, count(*)
From products
Group by product_id
Having count(*) > 1;


-- Check duplicates in orders
Select order_item_id, count(*)
From orders
Group by order_item_id
Having count(*) > 1;



-- Data validation

-- Validate product prices
Select *
From products
Where list_price <= 0;


-- Validate order quantity
Select *
From orders
Where quantity <= 0;


-- Validate unit prices
Select *
From orders
Where unit_price <= 0;


-- Validate discount percentage
Select *
From orders
Where discount_percent < 0
Or discount_percent > 100;


-- Validate order dates
Select o.order_id, o.order_date, c.registration_date
From orders o
Join customers c on o.customer_id = c.customer_id
Where o.order_date < c.registration_date;


-- Validate order status
Select *
From orders
Where order_status not in ("Delivered", "Cancelled", "Returned");



-- Requirement 1: Retrieve customer and order information

Select c.customer_id,c.customer_name,c.city,
o.order_id,o.order_date,p.product_name,p.category,o.quantity,o.unit_price,
o.order_status
from customers c
join orders o  on c.customer_id=o.Customer_id
join products p 
on o.product_id=p.product_id
order by o.order_date;


-- Requirement 2: Calculate customer lifetime revenue

select c.customer_id,c.customer_name,
round(sum(o.quantity*o.unit_price*(1-o.discount_percent/100)),2)as lifetime_revenue
from customers c
join orders o on c.customer_id=o.customer_id
where o.order_status="Delivered"
group by c.customer_id,c.customer_name
order by  lifetime_revenue desc;


-- Requirement 3: Identify repeat and inactive customers

-- Identify repeat customers

select c.customer_id,c.customer_name,count(distinct o.order_id) as total_orders
from customers c
join orders o on c.customer_id=o.customer_id
where order_status="Delivered"
group by c.customer_id,c.customer_name
having count(distinct o.order_id)>1
order by total_orders desc;

-- Total repeat customers

Select count(*) as total_repeat_customers
from (
    Select customer_id
    from orders
    where order_status = "Delivered"
    group by customer_id
    having count(distinct order_id) > 1
) as repeat_customers;


-- Identify inactive customers

Select c.customer_id,c.customer_name,
max(o.order_date) as last_purchase_date,
datediff("2025-12-31",max(o.order_date)) as inactive_days
from customers c
join orders o on c.customer_id = o.customer_id
where o.order_status = "Delivered"
group by c.customer_id,c.customer_name
having inactive_days > 90
order by inactive_days desc;

-- Total Inactive customers
select count(*) as Totai_inactive_customers
from(
select customer_id
from orders
where order_status="Delivered"
group by customer_id
having datediff("2025-12-31",Max(order_date))>90) as inactive_customers;



-- Requirement 4: Analyze category-wise sales

Select p.category,
count(distinct o.order_id) as total_orders,
sum(o.quantity) as total_quantity,
round(sum(o.quantity * o.unit_price *
(1 - o.discount_percent / 100)),2) as total_revenue
from orders o
join products p on o.product_id = p.product_id
where o.order_status = "Delivered"
group by p.category
order by total_revenue desc;

-- Requirement 5: Generate monthly revenue summaries

Select date_format(order_date,"%Y-%m") as sales_month,
count(distinct order_id) as total_orders,
sum(quantity) as total_quantity,
round(sum(quantity * unit_price *
(1 - discount_percent / 100)),2) as monthly_revenue
from orders
where order_status = "Delivered"
group by sales_month
order by sales_month;

