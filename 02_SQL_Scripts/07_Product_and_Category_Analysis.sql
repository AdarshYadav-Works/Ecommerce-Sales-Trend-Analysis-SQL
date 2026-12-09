USE Ecommerce_Sales_Analysis;
GO

SELECT TOP 10
    product_id,
    product_name,
    category,
    SUM(CAST(quantity AS BIGINT)) AS Units_Sold,
    COUNT(DISTINCT order_id) AS Total_Orders,
    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Total_Revenue,
    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Total_Profit

FROM dbo.vw_sales_analysis

GROUP BY
    product_id,
    product_name,
    category

ORDER BY Total_Revenue DESC;

SELECT TOP 10
    product_id,
    product_name,
    category,
    SUM(CAST(quantity AS BIGINT)) AS Units_Sold,
    COUNT(DISTINCT order_id) AS Total_Orders,
    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Total_Revenue,
    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Total_Profit

FROM dbo.vw_sales_analysis

GROUP BY
    product_id,
    product_name,
    category

ORDER BY Total_Revenue ASC;

SELECT
    category,

    COUNT(DISTINCT product_id)
        AS Total_Products,

    COUNT(DISTINCT order_id)
        AS Total_Orders,

    SUM(CAST(quantity AS BIGINT))
        AS Units_Sold,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Total_Revenue,

    CAST(SUM(cost) AS DECIMAL(19,2))
        AS Total_Cost,

    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Total_Profit,

    CAST(
        SUM(profit) * 100.0 /
        NULLIF(SUM(revenue), 0)
        AS DECIMAL(10,2)
    ) AS Profit_Margin_Pct

FROM dbo.vw_sales_analysis

GROUP BY category

ORDER BY Total_Revenue DESC;

WITH Category_Sales AS
(
    SELECT
        category,
        SUM(revenue) AS Category_Revenue
    FROM dbo.vw_sales_analysis
    GROUP BY category
)
SELECT
    category,

    CAST(Category_Revenue AS DECIMAL(19,2))
        AS Category_Revenue,

    CAST(
        Category_Revenue * 100.0 /
        NULLIF(SUM(Category_Revenue) OVER (), 0)
        AS DECIMAL(10,2)
    ) AS Revenue_Contribution_Pct,

    DENSE_RANK() OVER (
        ORDER BY Category_Revenue DESC
    ) AS Category_Rank

FROM Category_Sales

ORDER BY Category_Rank;

SELECT
    sales_year,
    sales_month,
    category,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Monthly_Revenue,

    COUNT(DISTINCT order_id)
        AS Monthly_Orders,

    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Monthly_Profit

FROM dbo.vw_sales_analysis

WHERE order_date IS NOT NULL

GROUP BY
    sales_year,
    sales_month,
    category

ORDER BY
    sales_year,
    sales_month,
    Monthly_Revenue DESC;

    SELECT TOP 10
    product_id,
    product_name,
    category,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Total_Revenue,

    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Total_Profit,

    CAST(
        SUM(profit) * 100.0 /
        NULLIF(SUM(revenue), 0)
        AS DECIMAL(10,2)
    ) AS Profit_Margin_Pct

FROM dbo.vw_sales_analysis

GROUP BY
    product_id,
    product_name,
    category

ORDER BY Total_Profit DESC;