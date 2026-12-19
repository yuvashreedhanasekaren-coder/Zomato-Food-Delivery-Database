-- Zomato Food Delivery Database
-- SQL Analysis Queries

-- --------------------------------------------------------------------------------------------------------------------------------------
-- 1. Basic SELECT Queries
-- Display all customer records
SELECT * FROM Customers;

-- Display all restaurant records
SELECT * FROM Restaurants;

-- Display all order records
SELECT * FROM Orders;

-- Display all delivery records
SELECT * FROM Deliveries;

-- Display all product records
SELECT * FROM Products;

-- Display all order item records
SELECT * FROM Order_Items;

-- ---------------------------------------------------------------------------------------------------------------------------------------------
-- 2. Database Record Summary
-- Count total records in all 6 tables

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Records FROM Customers
UNION ALL
SELECT 'Restaurants', COUNT(*) FROM Restaurants
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Deliveries', COUNT(*) FROM Deliveries
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items;

-- ---------------------------------------------------------------------------------------------------------------------------------
-- 3. WHERE CLAUSE
-- Exercise 1: Customers from Bangalore

SELECT *
FROM Customers
WHERE city = 'Bangalore';

-- Exercise 2: Customers who are NOT from Chennai

SELECT *
FROM Customers
WHERE city != 'Chennai';

-- Exercise 3: Restaurants with rating greater than 4.5

SELECT *
FROM Restaurants
WHERE rating > 4.5;

-- Exercise 4: Products with price less than 150

SELECT *
FROM Products
WHERE price < 150;

-- Exercise 5: Restaurants with rating greater than or equal to 4.5

SELECT *
FROM Restaurants
WHERE rating >= 4.5;

-- Exercise 6: Products priced at 100 or below

SELECT *
FROM Products
WHERE price <= 100;

-- Exercise 7: Customers from Bangalore with customer_id greater than 4

SELECT *
FROM Customers
WHERE city = 'Bangalore'
AND customer_id > 4;

-- Exercise 8: Customers from Bangalore or Chennai

SELECT *
FROM Customers
WHERE city = 'Bangalore'
OR city = 'Chennai';

-- Exercise 9: Customers from selected cities using IN

SELECT *
FROM Customers
WHERE city IN ('Bangalore', 'Chennai', 'Vellore');

-- Exercise 10: Products priced between 100 and 250

SELECT *
FROM Products
WHERE price BETWEEN 100 AND 250;

-- Exercise 11: Customers whose names start with S

SELECT *
FROM Customers
WHERE name LIKE 'S%';

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- ORDER BY 
-- Exercise 1: Restaurants sorted by rating (highest to lowest)

SELECT *
FROM Restaurants
ORDER BY rating DESC;

-- Exercise 2: Restaurants sorted by rating (lowest to highest)

SELECT *
FROM Restaurants
ORDER BY rating ASC;

-- DISTINCT 
-- Exercise 1: Display unique customer cities

SELECT DISTINCT city
FROM Customers;

-- LIMIT 
-- Exercise 1: Top 3 highest-rated restaurants

SELECT *
FROM Restaurants
ORDER BY rating DESC
LIMIT 3;

-- Aggregate
-- Exercise 1: Count total customers

SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- Exercise 2: Calculate total order amount

SELECT SUM(amount) AS Total_Revenue
FROM Orders;

-- Exercise 3: Calculate average order amount

SELECT AVG(amount) AS Average_Order_Amount
FROM Orders;

SELECT
    COUNT(*) AS Total_Orders,
    SUM(amount) AS Total_Revenue,
    AVG(amount) AS Average_Order_Amount
FROM Orders;

-- Exercise 4: Find minimum order amount

SELECT MIN(amount) AS Minimum_Order_Amount
FROM Orders;

-- Exercise 5: Find maximum order amount

SELECT MAX(amount) AS Maximum_Order_Amount
FROM Orders;

-------------------------------------------------------------------------------------------------------------------------------------------------
-- GROUP BY
-- Sample 

SELECT customer_id, SUM(amount)
FROM Orders
WHERE amount > 200
GROUP BY customer_id;

-- Exercise 1: Count Orders Per Customer

SELECT customer_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id;

-- Exercise 2: Total Spending Per Customer

SELECT customer_id, SUM(amount) AS total_spent
FROM Orders
GROUP BY customer_id;

-- Exercise 3: Average Order Amount Per Customer

SELECT customer_id, AVG(amount) AS average_order_amount
FROM Orders
GROUP BY customer_id;

-- Exercise 4: Highest Order Amount Per Customer

SELECT customer_id, MAX(amount) AS highest_order_amount
FROM Orders
GROUP BY customer_id;

-- Exercise 5: Lowest Order Amount Per Customer

SELECT customer_id, MIN(amount) AS lowest_order_amount
FROM Orders
GROUP BY customer_id;

-- Exercise 6: Rank Customers by Order Count

SELECT customer_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id
ORDER BY total_orders DESC;

-- Exercise 7: Customers With Multiple Orders

SELECT customer_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Exercise 8: Customers Spending More Than 1000

SELECT customer_id, SUM(amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(amount) > 1000;

-- Exercise 9: Customers with Average Order Above 500

SELECT customer_id, AVG(amount) AS average_order_amount
FROM Orders
GROUP BY customer_id
HAVING AVG(amount) > 500;

-- Exercise 10: Sorted High-Spending Customers

SELECT customer_id, SUM(amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(amount) > 1000
ORDER BY total_spent DESC;

-- GROUP BY Multiple Columns 
-- Exercise 1

SELECT customer_id, amount, COUNT(*) AS order_count
FROM Orders
GROUP BY customer_id, amount
ORDER BY customer_id, amount;

-- GROUP BY with JOIN 
-- Exercise 1

SELECT
    c.customer_id,
    COUNT(o.order_id) AS total_orders
FROM Customers c
INNER JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY total_orders DESC;

-- GROUP BY with Date Functions 
-- Exercise 1
-- Count orders per date

SELECT
    DATE(order_date) AS order_day,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY DATE(order_date)
ORDER BY order_day;

-- GROUP BY with Date Functions
-- Exercise 2
-- Count orders per month

SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    order_year,
    order_month;

-- GROUP BY with Date Functions 
-- Exercise 3
-- Count orders by weekday

SELECT
    DAYNAME(order_date) AS order_day,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY DAYNAME(order_date)
ORDER BY DAYOFWEEK(order_date);

-- Conditional Aggregation 
-- Exercise 1
-- Count orders by amount category

SELECT
    COUNT(CASE
        WHEN amount < 500 THEN 1
    END) AS low_value_orders,
    COUNT(CASE
        WHEN amount BETWEEN 500 AND 1000 THEN 1
    END) AS medium_value_orders,
    COUNT(CASE
        WHEN amount > 1000 THEN 1
    END) AS high_value_orders
FROM Orders;

-- Conditional Aggregation 
-- Exercise 2
-- Calculate sales by order amount category

SELECT
    SUM(CASE WHEN amount < 500 THEN amount ELSE 0 END) AS low_value_sales,
    SUM(CASE WHEN amount BETWEEN 500 AND 1000 THEN amount ELSE 0 END) AS medium_value_sales,
    SUM(CASE WHEN amount > 1000 THEN amount ELSE 0 END) AS high_value_sales
FROM Orders;

-- Conditional Aggregation 
-- Exercise 3
-- Count orders and calculate sales by amount category

SELECT
    COUNT(CASE WHEN amount < 500 THEN 1 END) AS low_orders,
    SUM(CASE WHEN amount < 500 THEN amount ELSE 0 END) AS low_sales,
    COUNT(CASE WHEN amount BETWEEN 500 AND 1000 THEN 1 END) AS medium_orders,
    SUM(CASE WHEN amount BETWEEN 500 AND 1000 THEN amount ELSE 0 END) AS medium_sales,
    COUNT(CASE WHEN amount > 1000 THEN 1 END) AS high_orders,
    SUM(CASE WHEN amount > 1000 THEN amount ELSE 0 END) AS high_sales
FROM Orders;
