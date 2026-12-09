USE Ecommerce_Sales_Analysis;
GO

-- 1. Preview the dataset
SELECT TOP 10 *
FROM dbo.online_sales;

-- 2. Count total records
SELECT COUNT(*) AS Total_Records
FROM dbo.online_sales;

-- 3. Count total columns
SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'online_sales'
AND TABLE_SCHEMA = 'dbo';

-- 4. Verify date range
SELECT
    MIN(order_date) AS Earliest_Order_Date,
    MAX(order_date) AS Latest_Order_Date
FROM dbo.online_sales;

-- 5. Verify unique orders, customers and products
SELECT
    COUNT(DISTINCT order_id) AS Total_Orders,
    COUNT(DISTINCT customer_id) AS Total_Customers,
    COUNT(DISTINCT product_id) AS Total_Products
FROM dbo.online_sales;