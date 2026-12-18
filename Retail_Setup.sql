CREATE DATABASE IF NOT EXISTS retail_store_db;
USE retail_store_db;

CREATE TABLE IF NOT EXISTS Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    join_date DATE
);

CREATE TABLE IF NOT EXISTS Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE IF NOT EXISTS Order_Details (
    detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers VALUES
(1, 'Rahul Das', 'Kolkata', '2026-01-10'),
(2, 'Priya Sen', 'Nabadwip', '2026-01-15'),
(3, 'Amit Roy', 'Krishnanagar', '2026-02-02'),
(4, 'Sneha Ghosh', 'Purbasthali', '2026-02-20'),
(5, 'Rohan Dey', 'Kalyani', '2026-03-05');

INSERT INTO Products VALUES
(101, 'Laptop Bag', 'Accessories', 1200.00),
(102, 'Wireless Mouse', 'Electronics', 650.00),
(103, 'USB Keyboard', 'Electronics', 950.00),
(104, 'Notebook Set', 'Stationery', 250.00),
(105, 'Water Bottle', 'Lifestyle', 400.00);

INSERT INTO Orders VALUES
(1001, 1, '2026-03-10'),
(1002, 2, '2026-03-12'),
(1003, 1, '2026-04-05'),
(1004, 3, '2026-04-18'),
(1005, 4, '2026-05-02'),
(1006, 2, '2026-05-15'),
(1007, 5, '2026-05-20');

INSERT INTO Order_Details VALUES
(1, 1001, 101, 1), (2, 1001, 102, 2),
(3, 1002, 103, 1), (4, 1002, 104, 3),
(5, 1003, 102, 1), (6, 1003, 105, 2),
(7, 1004, 101, 2),
(8, 1005, 103, 2), (9, 1005, 104, 2),
(10, 1006, 105, 3),
(11, 1007, 101, 1), (12, 1007, 103, 1);