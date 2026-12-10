DROP DATABASE IF EXISTS data_digger;

CREATE DATABASE data_digger;

USE data_digger;

CREATE TABLE customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE,
    address VARCHAR(50) NOT NULL
);

INSERT INTO customers(name,email,address)
VALUES ("Alice","alice12@gmail.com","Jamnagar"),
("John","john10@gmail.com","Rajkot"),
("Lily","lily01@gmail.com","Baroda"),
("Nick","nick123@gmail.com","Jamnagar"),
("Joey","joey21@gmail.com","Ahmedabad");

SELECT * FROM customers;

UPDATE customers SET address="Mumbai" WHERE customer_id=2;

DELETE FROM customers WHERE customer_id=4;

SELECT * FROM customers WHERE name="Alice";

CREATE TABLE orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE ,
    total_amt DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (customer_id,order_date,total_amt)
VALUES (1,CURDATE() - INTERVAL 15 DAY,5000),
(3,CURDATE() - INTERVAL 10 DAY,8000),
(2,CURDATE() - INTERVAL 5 DAY,4500),
(1,CURDATE() - INTERVAL 3 DAY,6000),
(5,CURDATE() - INTERVAL 2 DAY,7500);

SELECT * FROM orders;

SELECT * FROM orders WHERE order_id = 2;

UPDATE orders SET total_amt=7000 WHERE order_id = 3;  

SELECT * FROM orders where order_date >= CURDATE() - INTERVAL 7 DAY;

SELECT MAX(total_amt) AS Highest ,
MIN(total_amt) AS Lowest ,
AVG(total_amt) AS Average
FROM orders;

DELETE FROM orders WHERE order_id = 5;

CREATE TABLE products(
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(30) NOT NULL,
    price DECIMAL(10,2),
    stock INT NOT NULL
);

INSERT INTO products (product_name,price,stock)
VALUES("Laptop",50000,20),
("Mobile",30000,30),
("Tablet",15000,0),
("Headphones",2000,40),
("Smartwatch",5000,30);

SELECT * FROM products;

SELECT * FROM products ORDER BY price DESC;

UPDATE products SET price = 3000 WHERE product_id = 4; 

DELETE FROM products WHERE stock = 0;

SELECT * FROM products WHERE price BETWEEN 3000 AND 5000;

SELECT MAX(price) AS Most_Expensive, MIN(price) AS Cheapest FROM Products;

CREATE TABLE order_details(
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id  INT,
    product_id INT,
    quantity INT,
    sub_total DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_details(order_id,product_id,quantity,sub_total)
VALUES(1,1,1,50000),
(2,4,2,4000),
(2,4,1,3000),
(3,2,3,90000),
(4,5,1,5000);

SELECT * FROM order_details;

SELECT * FROM order_details WHERE order_id = 2;

SELECT SUM(sub_total) AS total_revenue FROM order_details;

SELECT product_id, SUM(quantity) AS TotalQuantitysold
FROM order_details GROUP BY product_id ORDER BY SUM(quantity) DESC 
LIMIT 3;

SELECT product_id, COUNT(*) AS no_ofrecords, SUM(quantity) AS totalsold
FROM order_details WHERE product_id = 2 GROUP BY product_id;