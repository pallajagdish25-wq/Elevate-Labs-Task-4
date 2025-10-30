CREATE DATABASE ecommerce_db;
USE ecommerce_db;


CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


INSERT INTO Customers VALUES
(1, 'Aarav Sharma', 'Hyderabad', 'India'),
(2, 'John Miller', 'New York', 'USA'),
(3, 'Sara Khan', 'Delhi', 'India'),
(4, 'Emma Brown', 'London', 'UK'),
(5, 'Ravi Patel', 'Mumbai', 'India');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 75000.00),
(102, 'Smartphone', 'Electronics', 40000.00),
(103, 'Headphones', 'Accessories', 2500.00),
(104, 'Office Chair', 'Furniture', 9000.00),
(105, 'Smartwatch', 'Electronics', 15000.00);

INSERT INTO Orders VALUES
(201, 1, '2024-04-01', 77500.00),
(202, 2, '2024-04-05', 15000.00),
(203, 3, '2024-04-07', 42500.00),
(204, 4, '2024-04-10', 9000.00),
(205, 5, '2024-04-12', 80000.00);

INSERT INTO OrderDetails VALUES
(1, 201, 101, 1, 75000.00),
(2, 201, 103, 1, 2500.00),
(3, 202, 105, 1, 15000.00),
(4, 203, 102, 1, 40000.00),
(5, 203, 103, 1, 2500.00),
(6, 204, 104, 1, 9000.00),
(7, 205, 101, 1, 75000.00),
(8, 205, 103, 2, 5000.00);


SELECT o.order_id, c.customer_name, c.city, o.order_date, o.total_amount
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;


SELECT c.country, SUM(o.total_amount) AS total_sales
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
GROUP BY c.country
ORDER BY total_sales DESC;


SELECT p.product_name, SUM(od.quantity * od.price) AS revenue
FROM OrderDetails od
JOIN Products p ON od.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 3;


SELECT c.customer_name, AVG(o.total_amount) AS avg_order_value
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name;


SELECT o.order_id, c.customer_name, o.total_amount
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > 50000
ORDER BY o.total_amount DESC;


SELECT customer_name, total_spent
FROM (
    SELECT c.customer_name, SUM(o.total_amount) AS total_spent
    FROM Orders o
    JOIN Customers c ON o.customer_id = c.customer_id
    GROUP BY c.customer_name
) AS summary
WHERE total_spent > (
    SELECT AVG(total_amount) FROM Orders
);


SELECT
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_sales,
    AVG(total_amount) AS avg_sales
FROM Orders;


CREATE VIEW customer_sales_summary AS
SELECT c.customer_name, c.city, SUM(o.total_amount) AS total_spent
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name, c.city;

CREATE INDEX idx_customer_id ON Orders(customer_id);


SELECT * FROM customer_sales_summary ORDER BY total_spent DESC;