/* ==========================================================
   Enterprise Sales Intelligence
   File: 03_advanced_queries.sql
   Advanced SQL Queries
   ========================================================== */

-------------------------------------------------------------
-- 1. Rank Customers by Revenue
-------------------------------------------------------------
SELECT
customer_name,
SUM(sales) AS revenue,
RANK() OVER(ORDER BY SUM(sales) DESC) AS customer_rank
FROM sales_data
GROUP BY customer_name;

-------------------------------------------------------------
-- 2. Dense Rank Products by Profit
-------------------------------------------------------------
SELECT
product_name,
SUM(profit) AS total_profit,
DENSE_RANK() OVER(ORDER BY SUM(profit) DESC) AS profit_rank
FROM sales_data
GROUP BY product_name;

-------------------------------------------------------------
-- 3. Row Number for Orders
-------------------------------------------------------------
SELECT
order_id,
customer_name,
sales,
ROW_NUMBER() OVER(
ORDER BY sales DESC
) AS row_num
FROM sales_data;

-------------------------------------------------------------
-- 4. Running Total of Revenue
-------------------------------------------------------------
SELECT
order_date,
sales,
SUM(sales)
OVER(
ORDER BY order_date
) AS running_total
FROM sales_data;

-------------------------------------------------------------
-- 5. Monthly Moving Average Sales
-------------------------------------------------------------
SELECT
order_year,
order_month,
ROUND(AVG(sales)::NUMERIC,2) AS avg_sales
FROM sales_data
GROUP BY order_year,order_month
ORDER BY order_year,order_month;

-------------------------------------------------------------
-- 6. Previous Order Sales (LAG)
-------------------------------------------------------------
SELECT
order_date,
sales,
LAG(sales)
OVER(
ORDER BY order_date
) AS previous_sales
FROM sales_data;

-------------------------------------------------------------
-- 7. Next Order Sales (LEAD)
-------------------------------------------------------------
SELECT
order_date,
sales,
LEAD(sales)
OVER(
ORDER BY order_date
) AS next_sales
FROM sales_data;

-------------------------------------------------------------
-- 8. Top 5 Customers using CTE
-------------------------------------------------------------
WITH customer_sales AS
(
SELECT
customer_name,
SUM(sales) AS revenue
FROM sales_data
GROUP BY customer_name
)

SELECT *
FROM customer_sales
ORDER BY revenue DESC
LIMIT 5;

-------------------------------------------------------------
-- 9. Top Product per Category
-------------------------------------------------------------
WITH ranked_products AS
(
SELECT
category,
product_name,
SUM(sales) revenue,

ROW_NUMBER()
OVER(
PARTITION BY category
ORDER BY SUM(sales) DESC
) rn

FROM sales_data

GROUP BY
category,
product_name
)

SELECT *

FROM ranked_products

WHERE rn=1;

-------------------------------------------------------------
-- 10. Customers Above Average Revenue
-------------------------------------------------------------
SELECT
customer_name,
SUM(sales) revenue

FROM sales_data

GROUP BY customer_name

HAVING SUM(sales) >

(
SELECT AVG(total_sales)

FROM

(
SELECT
SUM(sales) total_sales

FROM sales_data

GROUP BY customer_name

)t
);