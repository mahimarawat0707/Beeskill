-- Week 2: SQL for Data Analysis (SQLite). Table: sales
-- (order_id, customer_name, order_date, category, sub_category,
--  product_name, quantity, unit_price, total_price, region)

-- 1. SELECT + WHERE + ORDER BY: large orders in the South
SELECT order_id, customer_name, total_price FROM sales
WHERE region = 'South' AND total_price > 10000
ORDER BY total_price DESC;

-- 2. GROUP BY with SUM, AVG, COUNT
SELECT category, COUNT(*) AS orders, SUM(total_price) AS revenue,
       ROUND(AVG(total_price), 2) AS avg_value
FROM sales GROUP BY category ORDER BY revenue DESC;

-- 3. Top 10 customers
SELECT customer_name, COUNT(*) AS orders, SUM(total_price) AS total_spent
FROM sales GROUP BY customer_name ORDER BY total_spent DESC LIMIT 10;

-- 4. Average order value (overall)
SELECT ROUND(SUM(total_price) * 1.0 / COUNT(DISTINCT order_id), 2) AS avg_order_value FROM sales;

-- 5. Average order value by region
SELECT region, ROUND(SUM(total_price) * 1.0 / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM sales GROUP BY region ORDER BY avg_order_value DESC;

-- 6. Subquery: orders above the average
SELECT order_id, customer_name, total_price FROM sales
WHERE total_price > (SELECT AVG(total_price) FROM sales)
ORDER BY total_price DESC;

-- 7. CASE: label each order by size
SELECT order_id, total_price,
       CASE WHEN total_price >= 20000 THEN 'High'
            WHEN total_price >= 5000  THEN 'Medium'
            ELSE 'Low' END AS order_size
FROM sales;

-- 8. JOIN: each order against its category average
SELECT s.order_id, s.category, s.total_price, ROUND(c.avg_value, 2) AS category_avg
FROM sales s
JOIN (SELECT category, AVG(total_price) AS avg_value FROM sales GROUP BY category) c
  ON s.category = c.category;
