-- TASK 4: SQL for Data Analysis

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    order_date DATE
);

-- 1. SELECT + WHERE + ORDER BY
SELECT * FROM orders
WHERE amount > 500
ORDER BY amount DESC;

-- 2. GROUP BY + Aggregate
SELECT customer_id, SUM(amount) AS total_sales
FROM orders
GROUP BY customer_id;

-- 3. INNER JOIN
SELECT c.customer_name, o.order_id, o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- 4. LEFT JOIN
SELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- 5. Subquery
SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING SUM(amount) > 1000
);

-- 6. AVG()
SELECT AVG(amount) AS average_order_value
FROM orders;

-- 7. View
CREATE VIEW customer_sales AS
SELECT c.customer_name, SUM(o.amount) AS total_sales
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
GROUP BY c.customer_name;

-- 8. Index
CREATE INDEX idx_customer
ON orders(customer_id);
