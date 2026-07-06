-- 1. List all customers
SELECT * FROM customers;

-- 2. List all products under $20
SELECT product_name, price
FROM products
WHERE price < 20;

-- 3. Show all sales sorted by most recent date first
SELECT * FROM sales
ORDER BY sale_date DESC;

-- 4. Count total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 5. Find total quantity of items sold
SELECT SUM(quantity) AS total_items_sold
FROM sales;