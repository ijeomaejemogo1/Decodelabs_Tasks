-- 1. Select database
USE Sales_Analysis;

-- 2. Retrieve all records
SELECT *
FROM [Decolab_EDA_Task 1];

-- 3. Retrieve relevant sales records
SELECT orderid,
customer_id,
product,
Quantity,
unit_price,
order_status,
total_price
FROM [Decolab_EDA_Task 1];

-- 4. Highest order values
SELECT TOP 10
orderid,
customer_id,
product,
quantity,
total_price 
FROM [Decolab_EDA_Task 1]
ORDER BY total_price DESC;

-- 4. Orders with total price higher than 2000
SELECT orderid,
customer_id,
product,
total_price 
FROM [Decolab_EDA_Task 1]
WHERE total_price > 2000;

-- 5. Total revenue per product
SELECT
product,
COUNT(DISTINCT customer_id) AS Total_customers,
COUNT(*) AS total_orders,
SUM(total_price) AS Total_Revenue,
AVG(total_price) AS Average_Order_Amount,
AVG(quantity) AS Average_Order_Quantity
FROM [Decolab_EDA_Task 1]
GROUP BY product
ORDER BY Total_Revenue DESC;

-- 6. Revenue by year (2025 has incomplete months therefore it was excluded)
SELECT year,
SUM(total_price) AS Total_Revenue,
AVG(total_price) AS Average_Order_Amount
FROM [Decolab_EDA_Task 1]
WHERE Year IN (2023, 2024)
GROUP BY Year
ORDER BY year;

-- 7. Payment method used the most by customers
SELECT payment_method,
COUNT(*) AS Total_Transactions,
SUM(total_price) AS Total_Revenue
FROM [Decolab_EDA_Task 1]
GROUP BY payment_method
ORDER BY Total_Transactions DESC;