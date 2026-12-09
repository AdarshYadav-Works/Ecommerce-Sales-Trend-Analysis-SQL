USE Ecommerce_Sales_Analysis;
GO

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT order_item_id) AS Unique_Order_Items,
    COUNT(DISTINCT order_id) AS Total_Orders,
    COUNT(DISTINCT customer_id) AS Total_Customers,
    COUNT(DISTINCT product_id) AS Total_Products,
    MIN(order_date) AS Start_Date,
    MAX(order_date) AS End_Date
FROM dbo.vw_sales_analysis;

SELECT
    order_status,
    COUNT(*) AS Transaction_Lines,
    COUNT(DISTINCT order_id) AS Total_Orders,
    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Recorded_Revenue,
    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Recorded_Profit
FROM dbo.vw_sales_analysis
GROUP BY order_status
ORDER BY Total_Orders DESC;

WITH Monthly_Revenue AS
(
    SELECT
        month_start,
        SUM(revenue) AS Revenue
    FROM dbo.vw_sales_analysis
    WHERE order_date IS NOT NULL
    GROUP BY month_start
)
SELECT
    CAST(
        (SELECT SUM(revenue)
         FROM dbo.vw_sales_analysis)
        AS DECIMAL(19,2)
    ) AS Overall_Revenue,

    CAST(
        (SELECT SUM(Revenue)
         FROM Monthly_Revenue)
        AS DECIMAL(19,2)
    ) AS Aggregated_Monthly_Revenue,

    CAST(
        (SELECT SUM(revenue)
         FROM dbo.vw_sales_analysis)
        -
        (SELECT SUM(Revenue)
         FROM Monthly_Revenue)
        AS DECIMAL(19,2)
    ) AS Difference;

    SELECT
    order_id,
    COUNT(DISTINCT order_status) AS Status_Count
FROM dbo.vw_sales_analysis
GROUP BY order_id
HAVING COUNT(DISTINCT order_status) > 1;