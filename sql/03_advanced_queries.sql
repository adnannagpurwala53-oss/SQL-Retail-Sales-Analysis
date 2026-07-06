-- 1. Customers who spent more than the average customer spend (subquery)
SELECT 
    c.customer_name,
    SUM(s.quantity * p.price) AS total_spent
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_name
HAVING SUM(s.quantity * p.price) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(s2.quantity * p2.price) AS customer_total
        FROM sales s2
        JOIN products p2 ON s2.product_id = p2.product_id
        GROUP BY s2.customer_id
    )
)
ORDER BY total_spent DESC;

-- 2. Monthly revenue trend (CTE)
WITH monthly_revenue AS (
    SELECT 
        strftime('%Y-%m', sale_date) AS sale_month,
        SUM(s.quantity * p.price) AS revenue
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY sale_month
)
SELECT * FROM monthly_revenue
ORDER BY sale_month;

-- 3. Rank customers by total spend (window function)
SELECT 
    c.customer_name,
    SUM(s.quantity * p.price) AS total_spent,
    RANK() OVER (ORDER BY SUM(s.quantity * p.price) DESC) AS spend_rank
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_name;

-- 4. Running total of revenue over time (window function)
WITH daily_revenue AS (
    SELECT 
        sale_date,
        SUM(s.quantity * p.price) AS daily_total
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY sale_date
)
SELECT 
    sale_date,
    daily_total,
    SUM(daily_total) OVER (ORDER BY sale_date) AS running_total
FROM daily_revenue;

-- 5. Each customer's most purchased product (subquery + window function)
WITH product_counts AS (
    SELECT 
        s.customer_id,
        p.product_name,
        SUM(s.quantity) AS total_qty,
        RANK() OVER (PARTITION BY s.customer_id ORDER BY SUM(s.quantity) DESC) AS rnk
    FROM sales s
    JOIN products p ON s.product_id = p.product_id
    GROUP BY s.customer_id, p.product_name
)
SELECT customer_id, product_name, total_qty
FROM product_counts
WHERE rnk = 1;