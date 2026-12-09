USE Ecommerce_Sales_Analysis;
GO

SELECT
    sales_year,
    sales_month,
    month_name,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Monthly_Revenue,

    COUNT(DISTINCT order_id)
        AS Monthly_Orders,

    COUNT(DISTINCT customer_id)
        AS Monthly_Customers,

    SUM(CAST(quantity AS BIGINT))
        AS Units_Sold,

    CAST(
        SUM(revenue) /
        NULLIF(COUNT(DISTINCT order_id), 0)
        AS DECIMAL(19,2)
    ) AS Average_Order_Value

FROM dbo.vw_sales_analysis

WHERE order_date IS NOT NULL

GROUP BY
    sales_year,
    sales_month,
    month_name

ORDER BY
    sales_year,
    sales_month;

    SELECT
    sales_year,
    sales_quarter,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Quarterly_Revenue,

    COUNT(DISTINCT order_id)
        AS Quarterly_Orders,

    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Quarterly_Profit,

    CAST(
        SUM(profit) * 100.0 /
        NULLIF(SUM(revenue), 0)
        AS DECIMAL(10,2)
    ) AS Profit_Margin_Pct

FROM dbo.vw_sales_analysis

WHERE order_date IS NOT NULL

GROUP BY
    sales_year,
    sales_quarter

ORDER BY
    sales_year,
    sales_quarter;

    SELECT
    sales_year,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Annual_Revenue,

    COUNT(DISTINCT order_id)
        AS Annual_Orders,

    COUNT(DISTINCT customer_id)
        AS Annual_Customers,

    CAST(SUM(profit) AS DECIMAL(19,2))
        AS Annual_Profit,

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

FROM dbo.vw_sales_analysis

WHERE order_date IS NOT NULL

GROUP BY sales_year

ORDER BY sales_year;