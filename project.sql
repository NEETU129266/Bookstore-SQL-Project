DROP TABLE IF EXISTS books;

CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10,2),
    Stock INT
);
select *from books ;



DROP TABLE IF EXISTS Customers;

CREATE TABLE if not exists Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
INSERT INTO Customers
(Customer_ID, Name, Email, Phone, City, Country)
VALUES
(1, 'Deborah Griffith', 'balljoseph@wright-keith.net', '1234567891', 'South Craigfort', 'Denmark'),
(2, 'Crystal Clements', 'kimberlybennett@curtis.com', '1234567892', 'East Derekberg', 'Nicaragua'),
(3, 'Susan Fuller', 'beanmichael@burnett-stewart.net', '1234567893', 'Austinbury', 'Equatorial Guinea'),
(4, 'Jamie Ramirez', 'amandabodd@warren.com', '1234567894', 'Dianmouth', 'Slovenia'),
(5, 'Marcus Murphy', 'connerjohn@yahoo.com', '1234567895', 'Smithbury', 'Guinea-Bissau'),
(6, 'Stephen Vasquez', 'ricemiguel@yahoo.com', '1234567896', 'Hamiltonstad', 'Rwanda'),
(7, 'Susan Hicks', 'jeffrey91@yahoo.com', '1234567897', 'East Rebecca', 'Montenegro'),
(8, 'Matthew Johnson', 'austinkenneth@manning.net', '1234567898', 'Kirstenborough', 'Israel'),
(9, 'Matthew Williams', 'jeffrey41@diaz.com', '1234567899', 'Rebeccafurt', 'Somalia'),
(10, 'Ronald Osborn', 'staciekelley@heath.com', '1234567900', 'Lake Benjamin', 'Cameroon'),
(11, 'Thomas Garcia', 'rmiller@gmail.com', '1234567901', 'West Monicabury', 'Argentina'),
(12, 'Jennifer Murray', 'wilsonbrittany@hotmail.com', '1234567902', 'South Ashleychester', 'Zimbabwe'),
(13, 'Kristine Kim', 'sarahwilliams@hotmail.com', '1234567903', 'Lake Robert', 'Nigeria'),
(14, 'John Wood', 'johnsonalexander@gmail.com', '1234567904', 'Richardsonville', 'New Caledonia'),
(15, 'Vanessa Gaines', 'tbullock@gmail.com', '1234567905', 'Rodriguezmouth', 'Wallis and Futuna'),
(16, 'Stacey Flores', 'jackjackson@hotmail.com', '1234567906', 'East Michaelfurt', 'Saint Helena'),
(17, 'Christine Maldonado', 'ztaylor@yahoo.com', '1234567907', 'Smithborough', 'Chile'),
(18, 'David Watson', 'laurenlawson@alvarez-mcfarland.com', '1234567908', 'New Josephtown', 'Equatorial Guinea'),
(19, 'Marc Nash', 'joshua59@gmail.com', '1234567909', 'Davidton', 'French Guiana'),
(20, 'Robert Salas', 'schultzjohn@thomas.com', '1234567910', 'Schultzchester', 'Denmark'),
(21, 'Edgar Frost', 'maria51@gmail.com', '1234567911', 'Jonathanhaven', 'Saudi Arabia');
select *from customers;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10,2)
);
INSERT INTO Orders
(Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
VALUES
(1, 2, '2023-05-26', 2, 71.60),
(2, 4, '2023-01-23', 1, 43.52),
(3, 5, '2024-05-27', 3, 32.85),
(4, 8, '2023-11-25', 2, 97.98),
(5, 7, '2023-07-26', 1, 43.63),
(6, 1, '2024-10-11', 4, 85.36),
(7, 9, '2023-10-23', 2, 28.66),
(8, 10, '2024-05-07', 3, 73.89),
(9, 3, '2024-01-04', 2, 31.50),
(10, 11, '2024-07-09', 1, 35.95),
(11, 12, '2023-10-16', 2, 54.86),
(12, 6, '2024-06-17', 3, 19.68),
(13, 13, '2023-06-08', 2, 28.08),
(14, 14, '2023-08-24', 1, 6.04),
(15, 17, '2023-01-10', 4, 21.48),
(16, 18, '2023-10-06', 2, 78.94),
(17, 19, '2023-03-20', 3, 33.93),
(18, 20, '2024-08-07', 2, 96.26),
(19, 21, '2023-11-17', 1, 47.13),
(20, 2, '2023-07-14', 5, 179.00);

select *from Orders;

-------question no 1  Retrive all books in the fiction genre 

select *from books
where genre='Fiction';

---------question 2 find books published after the year 1950

select *from books
where published_year>1950;

----3 list all custome F


SELECT book_id, COUNT (ORDER_id) AS ORDER_COUNT 
from orders
group by book_id
order by order_count desc limit 1 ;


select b.book_id ,b.book name , count (o.order_id) as order_count
from book b
join order o
ON b.book_id = o.book_id
group by  b.book_id, b.book_name
order by order_count ;


SELECT b.book_id,
       b.title ,
       COUNT(o.order_id) AS order_count
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title 
ORDER BY order_count DESC;



select b.author ,sum(o.quantity)as total_book_sold
from orders o
join books b
on o.book_id=b.book_id
group by b.author;


SELECT b.book_id,
       b.title,
       b.stock,
       COALESCE(SUM(o.quantity), 0) AS order_quantity,
       b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_quantity
FROM books b
LEFT JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id;


