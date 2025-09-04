create database coffee_sales_db;
use coffee_sales_db;
describe `coffee shop sales`;
select * FROM `coffee shop sales`;
SET SQL_SAFE_UPDATEs = 0;

update `coffee shop sales`
SET transaction_date = str_to_date(transaction_date, '%d-%m-%Y');

alter table `coffee shop sales`
modify column transaction_date DATE;

update `coffee shop sales`
SET transaction_time = str_to_date(transaction_time, '%H:%i:%s');

alter table `coffee shop sales`
modify column transaction_time TIME;

-- Coffee Shop Sales Analysis with SQL

-- Sales & Revenue Analysis :
-- Calculate the total sales for each respective month.
SELECT 
    DATE_FORMAT(transaction_date, '%Y-%m') AS sales_month,
    round(SUM(transaction_qty * unit_price)) AS total_sales
FROM `coffee shop sales`
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY sales_month;

-- Determine the month-on-month increase or decrease in sales.
WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(transaction_date, '%Y-%m') AS sales_month,
        round(SUM(transaction_qty * unit_price)) AS total_sales
    FROM `coffee shop sales`
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
)
SELECT 
    sales_month,
    total_sales,
    LAG(total_sales) OVER (ORDER BY sales_month) AS prev_month_sales,
    total_sales - LAG(total_sales) OVER (ORDER BY sales_month) AS sales_difference,
    ROUND(100 * (total_sales - LAG(total_sales) OVER (ORDER BY sales_month)) 
          / NULLIF(LAG(total_sales) OVER (ORDER BY sales_month), 0), 2) AS pct_change
FROM monthly_sales
ORDER BY sales_month;

-- Product categories generate the highest total sales each month
SELECT 
    DATE_FORMAT(transaction_date, '%Y-%m') AS sales_month,
    product_category,
    ROUND(SUM(transaction_qty * unit_price), 2) AS total_sales
FROM `coffee shop sales`
GROUP BY sales_month, product_category
ORDER BY sales_month, total_sales DESC;

-- Top 5 best-selling products(by revenue)
SELECT 
    product_detail,
    ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM `coffee shop sales`
GROUP BY product_detail
ORDER BY total_revenue DESC
LIMIT 5;

-- Store location contributes the most to total sales
SELECT 
    store_location,
    ROUND(SUM(transaction_qty * unit_price), 2) AS total_sales
FROM `coffee shop sales`
GROUP BY store_location
ORDER BY total_sales DESC;

-- Order Analysis :
-- Calculate the total number of orders for each respective month.
SELECT 
    DATE_FORMAT(transaction_date, '%Y-%m') AS order_month,
    COUNT(DISTINCT transaction_id) AS total_orders
FROM `coffee shop sales`
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY order_month;

-- Determine the month-on-month increase or decrease in the number of orders.
WITH monthly_orders AS (
    SELECT 
        DATE_FORMAT(transaction_date, '%Y-%m') AS order_month,
        COUNT(DISTINCT transaction_id) AS total_orders
    FROM `coffee shop sales`
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
)
SELECT 
    order_month,
    total_orders,
    LAG(total_orders) OVER (ORDER BY order_month) AS prev_month_orders,
    total_orders - LAG(total_orders) OVER (ORDER BY order_month) AS order_difference,
    ROUND(
        100 * (total_orders - LAG(total_orders) OVER (ORDER BY order_month)) 
        / NULLIF(LAG(total_orders) OVER (ORDER BY order_month), 0), 2
    ) AS pct_change
FROM monthly_orders
ORDER BY order_month;

-- Distribution of sales by time of day (morning, afternoon, evening)
SELECT 
    CASE 
        WHEN HOUR(transaction_time) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(transaction_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN HOUR(transaction_time) BETWEEN 18 AND 22 THEN 'Evening'
        ELSE 'Late Night'
    END AS time_of_day,
    ROUND(SUM(transaction_qty * unit_price), 2) AS total_sales
FROM `coffee shop sales`
GROUP BY time_of_day
ORDER BY total_sales DESC;

-- Total Quantity Sold Analysis :
-- Calculate the total quantity sold for each respective month.
SELECT 
    DATE_FORMAT(transaction_date, '%Y-%m') AS sales_month,
    SUM(transaction_qty) AS total_quantity_sold
FROM `coffee shop sales`
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY sales_month;

-- Determine the month-on-month increase or decrease in the total quantity sold.
WITH monthly_qty AS (
    SELECT 
        DATE_FORMAT(transaction_date, '%Y-%m') AS sales_month,
        SUM(transaction_qty) AS total_quantity_sold
    FROM `coffee shop sales`
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
)
SELECT 
    sales_month,
    total_quantity_sold,
    LAG(total_quantity_sold) OVER (ORDER BY sales_month) AS prev_month_qty,
    total_quantity_sold - LAG(total_quantity_sold) OVER (ORDER BY sales_month) AS qty_difference,
    ROUND(
        100 * (total_quantity_sold - LAG(total_quantity_sold) OVER (ORDER BY sales_month)) 
        / NULLIF(LAG(total_quantity_sold) OVER (ORDER BY sales_month), 0), 2
    ) AS pct_change
FROM monthly_qty
ORDER BY sales_month;



