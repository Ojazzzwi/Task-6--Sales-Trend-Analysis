CREATE DATABASE olist_ecommerce;
USE olist_ecommerce;
SHOW TABLES;

DESCRIBE order_items;

-- Query 1: Monthly Revenue and Order Volume
SELECT
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Year,
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Month,
    ROUND(SUM(price + freight_value),2) AS Monthly_Revenue,
    COUNT(DISTINCT o.order_id) AS Order_Volume
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')),
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s'))
ORDER BY Year, Month;


-- Query 2: Revenue for 2018
SELECT
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Month,
    ROUND(SUM(price + freight_value),2) AS Revenue,
    COUNT(DISTINCT o.order_id) AS Orders
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) = 2018
GROUP BY
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s'))
ORDER BY Month;


-- Query 3: Top 3 Months by Revenue
SELECT
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Year,
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Month,
    ROUND(SUM(price + freight_value),2) AS Revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')),
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s'))
ORDER BY Revenue DESC
LIMIT 3;



-- Query 4: Average Order Value Per Month
SELECT
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Year,
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Month,
    ROUND(AVG(price + freight_value),2) AS Average_Order_Value
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')),
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s'))
ORDER BY Year, Month;


-- Query 5: Total Revenue by Year
SELECT
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Year,
    ROUND(SUM(price + freight_value),2) AS Total_Revenue,
    COUNT(DISTINCT o.order_id) AS Total_Orders
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s'))
ORDER BY Year;


-- Query 6: Top 5 Revenue-Generating Months
SELECT
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Year,
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')) AS Month,
    ROUND(SUM(price + freight_value),2) AS Revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY
    YEAR(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s')),
    MONTH(STR_TO_DATE(order_purchase_timestamp,'%Y-%m-%d %H:%i:%s'))
ORDER BY Revenue DESC
LIMIT 5;