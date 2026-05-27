CREATE TABLE BOOKS(
Book_ID serial primary key,
Title varchar(100),
Author varchar(100),
Genre varchar(50),
Published_Year int,
Price numeric(10,2),
Stock int
);


create table customers(
Customer_ID serial primary key ,
Name varchar(100),
Email varchar(150),
Phone varchar(20),
City varchar(100),
Country varchar(150)
);


create table orders(
Order_ID serial primary key,
Customer_ID int references customers(customer_id),
Book_ID int references books(book_id),
Order_Date date,
Quantity int,
Total_Amount numeric(10,2)
);


select * from books;
select * from customers;
select * from orders;



-- Q1 Retrieve all books in the 'Fiction' genre :

select * from books where genre = 'Fiction';

-- Q2 find books published after the year 1950  :

select * from books where published_year >1950;

-- Q3 list all the customer from canada :

select * from customers where country='Canada';

-- Q4 show orders placed in november 2023 :

select * from orders where order_date between '2020-11-01'and '2023-11-30';

-- Q5 retrieve the stock of books available :

select sum(stock) from books;

-- Q6 find the details of most expensive book :

select title, price from books order by price desc limit 1;

-- Q7 show all customers who ordered more than 1 quantity of a book :

select * from orders where quantity >1;

select c.name,o.quantity from orders o 
join customers c on o.customer_id = c.customer_id where quantity>1  ;

-- Q8 retrieve all orders where the total amount exceeds $20 :

select * from orders where total_amount>20;

-- Q9 list all the genres available in the books table :

select distinct(genre) from books;

-- Q10 find the book with the lowest stock :

select title,stock from books order by stock limit 1;

-- Q11 calculate the total revenue generated from all orders :

select sum(total_amount) as revenue from orders;





---- retrieve the total number of books for each genre :

select b.genre,sum(o.quantity) from orders o 
join books b on b.book_id=o.book_id
group by b.genre;  
 

---- find the average price of books in the 'Fantacy' genre :

select avg(price) as average_price from books where genre ='Fantasy';

---- list customer who have placed atleast 2 orders :

select c.customer_id,c.name,count(o.order_id) from orders o 
join customers c on o.customer_id=c.customer_id
group by c.customer_id ,c.name
having count(o.order_id)>=2;



select customer_id,count(order_id) from orders
group by customer_id 	
having count(order_id)>=2;


---- find the most frequently ordered book :

select o.book_id,b.title,count(o.order_id) as order_count from orders o
join books b on b.book_id=o.book_id
group by o.book_id,b.title
order by order_count desc limit 1;


---- show the top 3 most expensive books of 'Fantasy' genre :

select title,genre,price from books 
where genre ='Fantasy'
order by price desc limit 3;

---- retrieve the total quantity of books sold by each author :

select b.author,sum(o.quantity) as total_books_sold from orders o
join books b on o.book_id = b.book_id
group by b.author;

---- list the cities where customers who spent over $30 are located :

select distinct c.city,total_amount from orders o
join customers c on o.customer_id=c.customer_id
where total_amount>30;

---- find the customer who spent the most on orders :

select c.customer_id,c.name,sum(o.total_amount) as total_spent from orders o
join customers c on o.customer_id=c.customer_id
group by c.customer_id,c.name
order by total_spent desc limit 1;


---- calculate the stock remaining after fulfilling all orders :

select b.book_id,b.title,b.stock,coalesce(sum(o.quantity),0) as order_quantity,
b.stock-coalesce(sum(o.quantity),0) as remaining_quantity
from books b
left join orders o on b.book_id=o.book_id
group by b.book_id  order by b.book_id;


