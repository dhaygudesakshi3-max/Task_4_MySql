USE ecommerce_analysis;
SHOW TABLES;
SELECT * FROM sales_report;
SELECT * FROM sales_report
LIMIT 10;

SELECT *
FROM sales_report
WHERE status = 'Shipped';

SELECT DISTINCT status
FROM sales_report;

SELECT order_id,
       amount,
       ship_state
FROM sales_report
ORDER BY amount DESC;

SELECT ship_state,
       SUM(amount) AS total_sales
FROM sales_report
GROUP BY ship_state
ORDER BY total_sales DESC;

-- Aggregate Functions --
SELECT
COUNT(*) AS total_orders,
SUM(amount) AS total_revenue,
AVG(amount) AS average_order_value,
MAX(amount) AS highest_sale,
MIN(amount) AS lowest_sale
FROM sales_report;

-- Inner Join --
SELECT
    a.order_id,
    a.sku,
    a.category,
    a.amount,
    i.customer,
    i.gross_amount
FROM sales_report a
INNER JOIN international_sales_report i
ON a.sku = i.sku;

-- LEFT JOIN --
SELECT
    a.order_id,
    a.sku,
    a.category,
    a.amount,
    i.customer,
    i.gross_amount
FROM sales_report a
LEFT JOIN international_sales_report i
ON a.sku = i.sku;


-- RIGHT JOIN --
SELECT
    a.order_id,
    a.sku,
    a.category,
    i.customer,
    i.gross_amount
FROM sales_report a
RIGHT JOIN international_sales_report i
ON a.sku = i.sku;

-- FULL OUTER JOIN --
SELECT
    a.order_id,
    a.sku,
    a.category,
    i.customer,
    i.gross_amount
FROM sales_report a
LEFT JOIN international_sales_report i
ON a.sku = i.sku

UNION

SELECT
    a.order_id,
    a.sku,
    a.category,
    i.customer,
    i.gross_amount
FROM sales_report a
RIGHT JOIN international_sales_report i
ON a.sku = i.sku;

-- SUBQUERY --
SELECT order_id,
       sku,
       amount
FROM sales_report
WHERE amount >
(
    SELECT AVG(amount)
    FROM sales_report
);

-- create a view --
drop view state_sales;
CREATE VIEW state_sales AS
SELECT
    ship_state,
    SUM(amount) AS total_sales
FROM sales_report
GROUP BY ship_state;


-- Top 10 product ideas --
SELECT
    category,
    COUNT(*) AS total_orders
FROM sales_report
GROUP BY category
ORDER BY total_orders DESC
LIMIT 10;