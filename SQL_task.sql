CREATE DATABASE IF NOT EXISTS ecommerce_interview;
USE ecommerce_interview;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    country VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(30),
    payment_method VARCHAR(30),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);
select * from order_items;






-- Q21. Find customers who placed more than 5 orders.

select 
c.customer_name 
from customers c 
join orders o on o.customer_id=c.customer_id
group by c.customer_name
having count(*)>1;


-- Q22. Find top 5 customers based on total spending.

select c.customer_name
from customers c join orders o on c.customer_id=o.customer_id 
join order_items oi on oi.order_id=o.order_id
group by c.customer_name 
order by sum(oi.quantity * oi.unit_price) desc limit 5;

-- Q23. Find products sold more than 30 times.

select
 p.product_id,p.product_name
from products p 
join order_items oi on oi.product_id=p.product_id
group by p.product_id,p.product_name
having count(*)>50;

-- Q24. Find categories generating revenue greater than 500000.

select
p.category from products p 
join order_items oi on oi.product_id=p.product_id
group by p.category 
having sum(oi.quantity*oi.unit_price) >500000;

-- Q25. Find cities having more than 10 customers.

select city from customers group by city having count(*)>10;

-- Q26. Find the top 5 highest-selling products.

select p.product_name from products p 
join order_items oi on oi.product_id=oi.product_id
group by p.product_name 
order by count(*) desc limit 5;


-- Q27. Find the top 3 most profitable products.

select p.product_name
from products p
join order_items oi on oi.product_id=p.product_id
group by p.product_name
order by sum(oi.quantity * oi.unit_price) desc limit 5;



-- Q28. Find customers whose spending is above average customer spending.


select c.customer_name
from customers c join orders o on o.customer_id=c.customer_id
join order_items oi on oi.order_id=o.order_id
group by c.customer_name having sum(oi.quantity * oi.unit_price) >(select avg(quantity*unit_price) from order_items);






-- Q29. Find products contributing more than 10% of company revenue.


select p.product_name 
from products p 
join order_items oi on oi.product_id=p.product_id
group by p.product_name having sum(oi.quantity * oi.unit_price)>
(select sum(quantity * unit_price)*0.10 from order_items);


-- Q30. Find the city generating the highest revenue.


select c.city
 from customers c 
join orders o on o.customer_id=c.customer_id 
join order_items oi on oi.order_id=o.order_id
group by c.city 
order by sum(oi.quantity * oi.unit_price) desc limit 1;





select o.order_id, c.customer_name,o.order_date, o.status, o.payment_method from customers c join orders o on o.customer_id=i.customer_id
























