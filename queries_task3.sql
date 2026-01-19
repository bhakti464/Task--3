-- Use database
USE retail_db;

-- Check data
SELECT COUNT(*) FROM retail_sales;

-- Preview data
SELECT * FROM retail_sales LIMIT 10;

-- Filtering using WHERE
SELECT * FROM retail_sales
WHERE category = 'Electronics';

-- Sorting using ORDER BY
SELECT * FROM retail_sales
ORDER BY total_amount DESC;

-- Total sales by category
SELECT category, SUM(total_amount) AS total_sales
FROM retail_sales
GROUP BY category;

-- Average sales by category
SELECT category, AVG(total_amount) AS avg_sales
FROM retail_sales
GROUP BY category;

-- HAVING clause
SELECT category, SUM(total_amount) AS total_sales
FROM retail_sales
GROUP BY category
HAVING SUM(total_amount) > 100000;

-- Date range using BETWEEN
SELECT * FROM retail_sales
WHERE sale_date BETWEEN '2023-01-01' AND '2023-01-31';

-- Pattern matching using LIKE
SELECT * FROM retail_sales
WHERE customer_id LIKE 'C%';

-- Top 5 customers by spend
SELECT customer_id, SUM(total_amount) AS total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;
