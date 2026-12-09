USE Ecommerce_Sales_Analysis;
GO

SELECT
    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Total_Revenue,

    COUNT(DISTINCT order_id)
        AS Total_Orders,

    COUNT(DISTINCT customer_id)
        AS Total_Customers,

    COUNT(DISTINCT product_id)
        AS Total_Products,

    SUM(CAST(quantity AS BIGINT))
        AS Total_Units,

    CAST(SUM(cost) AS DECIMAL(19,2))
        AS Total_Cost,

    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Total_Profit,

    CAST(
        SUM(revenue) /
        NULLIF(COUNT(DISTINCT order_id), 0)
        AS DECIMAL(19,2)
    ) AS Average_Order_Value,

    CAST(
        SUM(profit) * 100.0 /
        NULLIF(SUM(revenue), 0)
        AS DECIMAL(10,2)
    ) AS Profit_Margin_Pct

FROM dbo.vw_sales_analysis;

SELECT
    order_status,
    COUNT(DISTINCT order_id) AS Total_Orders,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Total_Revenue,

    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Total_Profit,

    CAST(
        COUNT(DISTINCT order_id) * 100.0 /
        NULLIF(
            (SELECT COUNT(DISTINCT order_id)
             FROM dbo.vw_sales_analysis), 0
        ) AS DECIMAL(10,2)
    ) AS Order_Share_Pct

FROM dbo.vw_sales_analysis
GROUP BY order_status
ORDER BY Total_Orders DESC;