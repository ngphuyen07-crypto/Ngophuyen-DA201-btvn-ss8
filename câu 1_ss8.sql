create database session08_db;
use session08_db;

create table products(
product_id int primary key,
product_name varchar(100),
product_price decimal,
product_stock_quantity int
);

create table Customers(
customer_id int primary key,
customer_name varchar(150),
customer_city varchar(100)
);

create table orders(
order_id int primary key,
customer_id int,
foreign key (customer_id) references customers(customer_id),
order_date date,
total_amount DECIMAL
);

select count(*) as  total_products
from products;

select sum(total_amount) as  total_revenue
from orders;

select avg(product_price) as average_price
from products;

select max(total_amount) as max_order_amount
from orders;

select min(total_amount) as min_order_amount
from orders;

select count(*) as hanoi_customers_count
from customers
where customer_city like 'hà nội';



