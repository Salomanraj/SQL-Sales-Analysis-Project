--Project: Customer Sales Analysis
Create database customer_sales_db

create table customers(
Customer_id int primary key,
Customer_name varchar (100),
City varchar (50),
state varchar(50),
join_date date
)

INSERT INTO Customers VALUES
(101,'Rahul Sharma','Bangalore','Karnataka','2023-01-15'),
(102,'Priya Singh','Chennai','Tamil Nadu','2023-02-20'),
(103,'Arjun Kumar','Hyderabad','Telangana','2023-03-05'),
(104,'Sneha Patel','Mumbai','Maharashtra','2023-04-10'),
(105,'Vijay Das','Kolkata','West Bengal','2023-05-25');

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO Products VALUES
(1,'Laptop','Electronics',65000),
(2,'Mobile Phone','Electronics',25000),
(3,'Headphones','Accessories',2500),
(4,'Smart Watch','Accessories',4500),
(5,'Keyboard','Computer',1500);



CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);
INSERT INTO Orders VALUES
(1001,101,'2024-01-10'),
(1002,102,'2024-01-12'),
(1003,103,'2024-01-15'),
(1004,101,'2024-02-01'),
(1005,104,'2024-02-10'),
(1006,105,'2024-02-15');

CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

INSERT INTO Order_Details VALUES
(1,1001,1,1),
(2,1001,3,2),
(3,1002,2,1),
(4,1003,5,2),
(5,1004,4,1),
(6,1005,1,1),
(7,1006,2,2),
(8,1006,3,3);



--SQL Analysis Questions

--Basic
--1. Display all customers.
SELECT * FROM customers

--2. Display all products.

SELECT * FROM Products 

--3. Show all orders.
SELECT * FROM Orders

--4. Find customers from Bangalore.
SELECT * FROM customers
WHERE City = 'Bangalore'

--5. List products costing more than ₹5000.
SELECT * FROM Products
WHERE price > 5000

-----------Intermediate

--6. Count total customers.
SELECT 
COUNT(customer_id) as total_customers
FROM customers
        
--7. Find total number of orders.
SELECT 
COUNT (order_id) as total_orders
FROM Orders

--8. Calculate total sales for each order.
SELECT
	od.order_id,
	sum(p.price * od.quantity) as total_sales
from Order_Details od
join Products p
on od.product_id = p.product_id
group by 
od.order_id;


--9. Find the highest-priced product.
--Method 1
SELECT
	product_name,
	price
from Products 
where price =( 
select  max(price)
from Products)

--Method 2

Select top 1
	product_name,
	price
from Products
order by price desc;

--10. Find the average product price.
Select
	avg(price) as average_price
from Products


-----------JOIN Queries
--11. Show customer names with their orders.
SELECT 
	c.customer_name,
	o.order_id,
	o.order_date
from customers c
join Orders o
on c.Customer_id = o.customer_id;


--12. Show products purchased by each customer.
select 
	c.Customer_name,
	o.order_id
from Orders o
join customers c
on o.customer_id = c.Customer_id;
	
--13. Display customer name, product name, quantity, and order date.
SELECT
	c.customer_name,
	p.product_name,
	od.quantity,
	o.order_date
from customers c
join Orders o
on c.Customer_id = o.customer_id
join Order_Details od
on o.order_id = od.order_id
join Products p
on od.product_id = p.product_id;


--14. Find customers who bought laptops.
select 
	o.customer_id,
	o.order_id,
	c.customer_name,
	p.product_name
from customers c
join Orders o
on c.Customer_id=o.customer_id
join Order_Details od
on od.order_id = o.order_id
join Products p
on od.product_id = p.product_id
where product_name= 'laptop';

--15. List all customers who never placed an order.
Select
	c.customer_name
from customers c
left join Orders o
on c.Customer_id = o.customer_id
where o.order_id is null;


-----------Aggregate Functions

--16. Total revenue generated.
select 
	sum(p.price *od.quantity)as total_revenue
from Products p
join Order_Details od
on p.product_id = od.product_id;

--17. Revenue by product.
Select 
	p.Product_name,
	sum(p.price * od.quantity)as product_revenue
from Products p
join Order_Details od
on p.product_id = od.product_id
group by 
p.product_name;
 
--18. Revenue by customer.
select
	c.customer_name,
	sum(p.price * od.quantity) as customer_revenue
from customers c
join Orders o
on c.Customer_id = o.customer_id
join Order_Details od
on od.order_id = o.order_id
join Products p
on p.product_id = od.product_id
group by 
c.Customer_name;

--19. Top-selling product.

select top 1
	p.Product_name,
	sum(od.quantity) as total_quality_sold
from Products p
join Order_Details od
on p.product_id = od.product_id
group by 
product_name
order by  total_quality_sold desc;

--20. Most valuable customer.
select top 1
	c.customer_name,
	sum(p.price*od.quantity) as spent_most_money
from customers c
join Orders o
on c.Customer_id = o.customer_id
join Order_Details od
on o.order_id = od.order_id
join Products p
on od.product_id = p.product_id
group by c.customer_name
order by spent_most_money desc;
	


------------Advanced
--21. Rank customers by total spending.
select
	c.customer_name,
	sum(p.price*od.quantity) as total_spending,
	rank()over(
	order by sum( p.price * od.quantity) desc) as customer_rank
from customers c
join Orders o
on c.Customer_id = o.customer_id
join Order_Details od
on o.order_id = od.order_id
join Products p
on od.product_id = p.product_id
group by c.Customer_name;

--22. Find monthly sales.
select
	month(o.order_date)as month_number,
	sum(p.price * od.quantity) as monthly_sales
from Orders o
join Order_Details od
on o.order_id = od.order_id
join Products p
on od.product_id = p.product_id
group by
month(o.order_date);


--23. Top 3 customers by revenue.
Select top 3
	c.customer_name,
	sum(p.price * od.quantity) as customer_revenue
from customers c
join  Orders o
on c.Customer_id = o.customer_id
join Order_Details od
on o.order_id = od.order_id
join Products p
on od.product_id = p.product_id
group by 
c.Customer_name
order by customer_revenue desc;

--24. Number of products sold in each category.
select
	p.category,
	sum(od.quantity)as sold_category
from Products p
join Order_Details od
on p.product_id = od.product_id
group by p.category
order by sold_category desc;

--25. Create a sales report using multiple JOINs.
SELECT	
	c.customer_name,
	o.order_date,
	p.product_name,
	p.category,
	od.quantity,
	p.price,
	(p.price * od.quantity) as revenue 
from customers c
join Orders o
on c.Customer_id = o.Customer_id
join Order_Details od
on o.order_id = od.order_id
join Products p
on od.product_id = p.product_id


select * from customers
select * from Orders
select * from Products
select * from Order_Details

--# SQL Sales Analysis Project – Conclusion

--	This SQL Sales Analysis Project helped me strengthen my SQL skills by solving 
--25 real-world business problems commonly encountered in Data Analyst roles. 
--	Throughout the project, I worked with multiple related tables such as Customers, Orders, 
--Order_Details, and Products to perform data analysis using SQL.

--	During this project, I learned how to retrieve, filter, sort, and analyze data using 
--SQL queries. I gained practical experience with INNER JOIN, LEFT JOIN, aggregate functions 
--(SUM, AVG, MAX, COUNT), GROUP BY, ORDER BY, TOP, date functions, and window functions 
--like RANK(). I also learned how to calculate business metrics such as total revenue,
--monthlysales, customer spending, top-selling products, and category-wise sales.

--#One of the most valuable lessons from this project was understanding the relationships 
--between tables and choosing the correct JOIN based on the business requirement. 
--I also improved my ability to interpret business questions and convert them into SQL queries
--instead of simply memorizing syntax.

------### Skills Demonstrated

--* SQL Query Writing
--* Data Retrieval and Filtering
--* INNER JOIN and LEFT JOIN
--* Aggregate Functions (SUM, AVG, COUNT, MAX)
--* GROUP BY and ORDER BY
--* Window Functions (RANK)
--* Revenue and Sales Analysis
--* Customer and Product Analysis
--* Business Reporting
--* Data Analysis and Problem Solving

--	This project significantly improved my SQL proficiency and prepared me for Data Analyst
--interview questions by applying SQL to solve practical business scenarios. 
--	It has also increased my confidence in working with relational databases and performing
--data analysis using SQL Server.


