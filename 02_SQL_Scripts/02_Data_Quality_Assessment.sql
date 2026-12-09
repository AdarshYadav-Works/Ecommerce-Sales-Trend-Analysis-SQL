USE Ecommerce_Sales_Analysis;
GO

SELECT
    COUNT(*) - COUNT(order_item_id) AS Missing_Item_ID,
    COUNT(*) - COUNT(order_id) AS Missing_Order_ID,
    COUNT(*) - COUNT(order_date) AS Missing_Order_Date,
    COUNT(*) - COUNT(customer_id) AS Missing_Customer_ID,
    COUNT(*) - COUNT(product_id) AS Missing_Product_ID,
    COUNT(*) - COUNT(quantity) AS Missing_Quantity,
    COUNT(*) - COUNT(unit_price) AS Missing_Unit_Price,
    COUNT(*) - COUNT(line_total) AS Missing_Revenue,
    COUNT(*) - COUNT(order_status) AS Missing_Order_Status
FROM dbo.online_sales;

SELECT
    order_item_id,
    COUNT(*) AS Duplicate_Count
FROM dbo.online_sales
GROUP BY order_item_id
HAVING COUNT(*) > 1;

SELECT
    SUM(CASE WHEN quantity <= 0
        THEN 1 ELSE 0 END) AS Invalid_Quantity,

    SUM(CASE WHEN unit_price <= 0
        THEN 1 ELSE 0 END) AS Non_Positive_Price,

    SUM(CASE WHEN discount_amount < 0
        THEN 1 ELSE 0 END) AS Negative_Discount,

    SUM(CASE WHEN line_total < 0
        THEN 1 ELSE 0 END) AS Negative_Revenue,

    SUM(CASE WHEN line_total = 0
        THEN 1 ELSE 0 END) AS Zero_Revenue,

    SUM(CASE WHEN line_cost < 0
        THEN 1 ELSE 0 END) AS Negative_Cost

FROM dbo.online_sales;

SELECT
    order_status,
    COUNT(*) AS Total_Order_Lines,
    COUNT(DISTINCT order_id) AS Total_Orders,
    SUM(CAST(line_total AS DECIMAL(18,2))) AS Revenue
FROM dbo.online_sales
GROUP BY order_status
ORDER BY Total_Orders DESC;

SELECT
    COUNT(*) AS Revenue_Mismatches
FROM dbo.online_sales
WHERE ABS(
    (quantity * unit_price - discount_amount)
    - line_total
) > 0.01;