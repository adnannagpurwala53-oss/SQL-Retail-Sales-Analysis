-- Customers
INSERT INTO customers (customer_id, customer_name, city, signup_date) VALUES
(1, 'Aisha Khan', 'Mumbai', '2023-01-15'),
(2, 'Rohan Mehta', 'Delhi', '2023-02-20'),
(3, 'Priya Sharma', 'Bangalore', '2023-03-10'),
(4, 'Vikram Singh', 'Pune', '2023-04-05'),
(5, 'Sneha Reddy', 'Hyderabad', '2023-05-12'),
(6, 'Arjun Nair', 'Chennai', '2023-06-18'),
(7, 'Neha Gupta', 'Mumbai', '2023-07-22'),
(8, 'Karan Malhotra', 'Delhi', '2023-08-30');

-- Products
INSERT INTO products (product_id, product_name, category, price) VALUES
(1, 'Wireless Mouse', 'Electronics', 15.99),
(2, 'Bluetooth Headphones', 'Electronics', 45.50),
(3, 'Office Chair', 'Furniture', 120.00),
(4, 'Desk Lamp', 'Furniture', 22.75),
(5, 'Notebook Set', 'Stationery', 8.99),
(6, 'Backpack', 'Accessories', 35.00),
(7, 'Water Bottle', 'Accessories', 12.50),
(8, 'USB-C Cable', 'Electronics', 9.99);

-- Sales
INSERT INTO sales (sale_id, customer_id, product_id, quantity, sale_date) VALUES
(1, 1, 1, 2, '2024-01-05'),
(2, 2, 3, 1, '2024-01-08'),
(3, 3, 2, 1, '2024-01-10'),
(4, 4, 5, 5, '2024-01-12'),
(5, 5, 4, 1, '2024-01-15'),
(6, 1, 6, 1, '2024-01-18'),
(7, 6, 7, 3, '2024-01-20'),
(8, 7, 8, 2, '2024-01-22'),
(9, 2, 1, 1, '2024-01-25'),
(10, 8, 2, 1, '2024-01-28'),
(11, 3, 3, 1, '2024-02-02'),
(12, 4, 6, 2, '2024-02-05'),
(13, 5, 5, 3, '2024-02-08'),
(14, 6, 4, 1, '2024-02-10'),
(15, 1, 8, 4, '2024-02-14'),
(16, 7, 7, 2, '2024-02-16'),
(17, 8, 1, 3, '2024-02-19'),
(18, 2, 2, 1, '2024-02-22'),
(19, 3, 6, 1, '2024-02-25'),
(20, 4, 4, 2, '2024-02-28');