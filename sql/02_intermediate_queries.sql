/* ==========================================================
   Enterprise Sales Intelligence
   File: 02_intermediate_queries.sql
   Intermediate SQL Queries
   ========================================================== */

-------------------------------------------------------------
-- 1. Monthly Revenue Trend
-------------------------------------------------------------
SELECT
order_year,
order_month,
ROUND(SUM(sales)::NUMERIC,2) AS revenue
FROM sales_data
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-------------------------------------------------------------
-- 2. Monthly Profit Trend
-------------------------------------------------------------
SELECT
order_year,
order_month,
ROUND(SUM(profit)::NUMERIC,2) AS profit
FROM sales_data
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-------------------------------------------------------------
-- 3. Top 10 States by Revenue
-------------------------------------------------------------
SELECT
state,
ROUND(SUM(sales)::NUMERIC,2) AS revenue
FROM sales_data
GROUP BY state
ORDER BY revenue DESC
LIMIT 10;

-------------------------------------------------------------
-- 4. Top 10 Cities by Revenue
-------------------------------------------------------------
SELECT
city,
ROUND(SUM(sales)::NUMERIC,2) AS revenue
FROM sales_data
GROUP BY city
ORDER BY revenue DESC
LIMIT 10;

-------------------------------------------------------------
-- 5. Sales by Customer Segment
-------------------------------------------------------------
SELECT
segment,
ROUND(SUM(sales)::NUMERIC,2) AS revenue
FROM sales_data
GROUP BY segment
ORDER BY revenue DESC;

-------------------------------------------------------------
-- 6. Profit by Customer Segment
-------------------------------------------------------------
SELECT
segment,
ROUND(SUM(profit)::NUMERIC,2) AS profit
FROM sales_data
GROUP BY segment
ORDER BY profit DESC;

-------------------------------------------------------------
-- 7. Average Discount by Category
-------------------------------------------------------------
SELECT
category,
ROUND(AVG(discount)::NUMERIC,2) AS avg_discount
FROM sales_data
GROUP BY category
ORDER BY avg_discount DESC;

-------------------------------------------------------------
-- 8. Average Profit Margin by Category
-------------------------------------------------------------
SELECT
category,
ROUND(AVG(profit_margin)::NUMERIC,2) AS avg_profit_margin
FROM sales_data
GROUP BY category
ORDER BY avg_profit_margin DESC;

-------------------------------------------------------------
-- 9. Top 10 Customers by Profit
-------------------------------------------------------------
SELECT
customer_name,
ROUND(SUM(profit)::NUMERIC,2) AS total_profit
FROM sales_data
GROUP BY customer_name
ORDER BY total_profit DESC
LIMIT 10;

-------------------------------------------------------------
-- 10. Top 10 Products by Profit
-------------------------------------------------------------
SELECT
product_name,
ROUND(SUM(profit)::NUMERIC,2) AS total_profit
FROM sales_data
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-------------------------------------------------------------
-- 11. Average Sales Per State
-------------------------------------------------------------
SELECT
state,
ROUND(AVG(sales)::NUMERIC,2) AS avg_sales
FROM sales_data
GROUP BY state
ORDER BY avg_sales DESC;

-------------------------------------------------------------
-- 12. Total Quantity Sold by Category
-------------------------------------------------------------
SELECT
category,
SUM(quantity) AS total_quantity
FROM sales_data
GROUP BY category
ORDER BY total_quantity DESC;

-------------------------------------------------------------
-- 13. Region-wise Profit Margin
-------------------------------------------------------------
SELECT
region,
ROUND(AVG(profit_margin)::NUMERIC,2) AS avg_profit_margin
FROM sales_data
GROUP BY region
ORDER BY avg_profit_margin DESC;

-------------------------------------------------------------
-- 14. Orders Per Year
-------------------------------------------------------------
SELECT
order_year,
COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
GROUP BY order_year
ORDER BY order_year;

-------------------------------------------------------------
-- 15. Highest Revenue Product Category
-------------------------------------------------------------
SELECT
category,
ROUND(SUM(sales)::NUMERIC,2) AS revenue
FROM sales_data
GROUP BY category
ORDER BY revenue DESC
LIMIT 1;