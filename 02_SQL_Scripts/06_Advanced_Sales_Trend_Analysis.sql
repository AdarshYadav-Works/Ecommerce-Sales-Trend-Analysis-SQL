USE Ecommerce_Sales_Analysis;
GO

WITH Monthly_Sales AS
(
    SELECT
        month_start,
        SUM(revenue) AS Monthly_Revenue,
        COUNT(DISTINCT order_id) AS Monthly_Orders
    FROM dbo.vw_sales_analysis
    WHERE order_date IS NOT NULL
    GROUP BY month_start
),
Previous_Month AS
(
    SELECT
        *,
        LAG(month_start) OVER (
            ORDER BY month_start
        ) AS Previous_Month_Date,
        LAG(Monthly_Revenue) OVER (
            ORDER BY month_start
        ) AS Previous_Revenue,
        LAG(Monthly_Orders) OVER (
            ORDER BY month_start
        ) AS Previous_Orders
    FROM Monthly_Sales
)
SELECT
    month_start,
    CAST(Monthly_Revenue AS DECIMAL(19,2))
        AS Monthly_Revenue,
    CAST(Previous_Revenue AS DECIMAL(19,2))
        AS Previous_Revenue,

    CASE WHEN DATEDIFF(MONTH, Previous_Month_Date,
                      month_start) = 1
    THEN CAST(
        (Monthly_Revenue - Previous_Revenue) * 100.0
        / NULLIF(Previous_Revenue, 0)
        AS DECIMAL(10,2)
    ) END AS Revenue_MoM_Growth_Pct,

    Monthly_Orders,
    Previous_Orders,

    CASE WHEN DATEDIFF(MONTH, Previous_Month_Date,
                      month_start) = 1
    THEN CAST(
        (Monthly_Orders - Previous_Orders) * 100.0
        / NULLIF(Previous_Orders, 0)
        AS DECIMAL(10,2)
    ) END AS Order_MoM_Growth_Pct

FROM Previous_Month
ORDER BY month_start;

WITH Monthly_Sales AS
(
    SELECT
        month_start,
        SUM(revenue) AS Monthly_Revenue,
        COUNT(DISTINCT order_id) AS Monthly_Orders
    FROM dbo.vw_sales_analysis
    WHERE order_date IS NOT NULL
    GROUP BY month_start
)
SELECT
    current_year.month_start,

    CAST(current_year.Monthly_Revenue
        AS DECIMAL(19,2)) AS Current_Revenue,

    CAST(previous_year.Monthly_Revenue
        AS DECIMAL(19,2)) AS Previous_Year_Revenue,

    CAST(
        (current_year.Monthly_Revenue -
         previous_year.Monthly_Revenue) * 100.0
        / NULLIF(previous_year.Monthly_Revenue, 0)
        AS DECIMAL(10,2)
    ) AS Revenue_YoY_Growth_Pct,

    current_year.Monthly_Orders AS Current_Orders,
    previous_year.Monthly_Orders AS Previous_Year_Orders,

    CAST(
        (current_year.Monthly_Orders -
         previous_year.Monthly_Orders) * 100.0
        / NULLIF(previous_year.Monthly_Orders, 0)
        AS DECIMAL(10,2)
    ) AS Order_YoY_Growth_Pct

FROM Monthly_Sales AS current_year

LEFT JOIN Monthly_Sales AS previous_year
    ON previous_year.month_start =
       DATEADD(YEAR, -1, current_year.month_start)

ORDER BY current_year.month_start;

SELECT TOP 3
    sales_year,
    sales_month,
    month_name,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Monthly_Revenue,

    COUNT(DISTINCT order_id)
        AS Monthly_Orders

FROM dbo.vw_sales_analysis
WHERE order_date IS NOT NULL

GROUP BY
    sales_year,
    sales_month,
    month_name

ORDER BY
    Monthly_Revenue DESC,
    sales_year,
    sales_month;

    SELECT TOP 3
    sales_year,
    sales_month,
    month_name,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Monthly_Revenue,

    COUNT(DISTINCT order_id)
        AS Monthly_Orders

FROM dbo.vw_sales_analysis
WHERE order_date IS NOT NULL

GROUP BY
    sales_year,
    sales_month,
    month_name

ORDER BY
    Monthly_Revenue ASC,
    sales_year,
    sales_month;

    WITH Monthly_Sales AS
(
    SELECT
        month_start,
        SUM(revenue) AS Monthly_Revenue,
        COUNT(DISTINCT order_id) AS Monthly_Orders
    FROM dbo.vw_sales_analysis
    WHERE order_date IS NOT NULL
    GROUP BY month_start
)
SELECT
    month_start,

    CAST(Monthly_Revenue AS DECIMAL(19,2))
        AS Monthly_Revenue,

    Monthly_Orders,

    DENSE_RANK() OVER (
        ORDER BY Monthly_Revenue DESC
    ) AS Revenue_Rank

FROM Monthly_Sales
ORDER BY Revenue_Rank, month_start;

SELECT
    sales_year,
    sales_month,
    month_name,

    CAST(SUM(revenue) AS DECIMAL(19,2))
        AS Monthly_Revenue,

    COUNT(DISTINCT order_id)
        AS Monthly_Orders

FROM dbo.vw_sales_analysis

WHERE order_date >= '20250101'
AND order_date < '20260101'

GROUP BY
    sales_year,
    sales_month,
    month_name

ORDER BY sales_year, sales_month;