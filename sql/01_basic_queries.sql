/* ==========================================================
   Enterprise Sales Intelligence
   File: 01_basic_queries.sql
   Basic Business SQL Queries
   ========================================================== */

-------------------------------------------------------------
-- 1. Total Revenue
-------------------------------------------------------------
SELECT
ROUND(SUM(sales)::NUMERIC, 2) AS total_revenue
FROM sales_data;

-------------------------------------------------------------
-- 2. Total Profit
-------------------------------------------------------------
SELECT
ROUND(SUM(profit)::NUMERIC, 2) AS total_profit
FROM sales_data;

-------------------------------------------------------------
-- 3. Total Orders
-------------------------------------------------------------
SELECT
COUNT(DISTINCT order_id) AS total_orders
FROM sales_data;

-------------------------------------------------------------
-- 4. Total Customers
-------------------------------------------------------------
SELECT
COUNT(DISTINCT customer_id) AS total_customers
FROM sales_data;

-------------------------------------------------------------
-- 5. Average Order Value
-------------------------------------------------------------
SELECT
ROUND(
    (SUM(sales) / COUNT(DISTINCT order_id))::NUMERIC,
    2
) AS average_order_value
FROM sales_data;

-------------------------------------------------------------
-- 6. Revenue by Category
-------------------------------------------------------------
SELECT
category,
ROUND(SUM(sales)::NUMERIC, 2) AS revenue
FROM sales_data
GROUP BY category
ORDER BY revenue DESC;

-------------------------------------------------------------
-- 7. Profit by Category
-------------------------------------------------------------
SELECT
category,
ROUND(SUM(profit)::NUMERIC, 2) AS total_profit
FROM sales_data
GROUP BY category
ORDER BY total_profit DESC;

-------------------------------------------------------------
-- 8. Revenue by Region
-------------------------------------------------------------
SELECT
region,
ROUND(SUM(sales)::NUMERIC, 2) AS revenue
FROM sales_data
GROUP BY region
ORDER BY revenue DESC;

-------------------------------------------------------------
-- 9. Top 10 Customers by Revenue
-------------------------------------------------------------
SELECT
customer_name,
ROUND(SUM(sales)::NUMERIC, 2) AS revenue
FROM sales_data
GROUP BY customer_name
ORDER BY revenue DESC
LIMIT 10;

-------------------------------------------------------------
-- 10. Top 10 Products by Revenue
-------------------------------------------------------------
SELECT
product_name,
ROUND(SUM(sales)::NUMERIC, 2) AS revenue
FROM sales_data
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;


