USE Ecommerce_Sales_Analysis;
GO

CREATE OR ALTER VIEW dbo.vw_sales_analysis AS

SELECT
    order_item_id,
    order_id,
    order_date,
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    DATEPART(QUARTER, order_date) AS sales_quarter,
    DATENAME(MONTH, order_date) AS month_name,
    DATEFROMPARTS(
        YEAR(order_date),
        MONTH(order_date),
        1
    ) AS month_start,
    TRIM(order_status) AS order_status,
    customer_id,
    country_code,
    acquisition_channel,
    customer_segment,
    product_id,
    product_name,
    category,
    quantity,
    CAST(unit_price AS DECIMAL(19,4)) AS unit_price,
    CAST(discount_amount AS DECIMAL(19,4)) AS discount_amount,
    CAST(line_total AS DECIMAL(19,4)) AS revenue,
    CAST(line_cost AS DECIMAL(19,4)) AS cost,
    CAST(line_total AS DECIMAL(19,4)) -
    CAST(line_cost AS DECIMAL(19,4)) AS profit

FROM dbo.online_sales;
GO

-- Preview standardized data
SELECT TOP 10 *
FROM dbo.vw_sales_analysis;

-- Verify record count
SELECT
    (SELECT COUNT(*) FROM dbo.online_sales)
        AS Original_Records,
    (SELECT COUNT(*) FROM dbo.vw_sales_analysis)
        AS View_Records;

-- Verify order statuses
SELECT
    order_status,
    COUNT(DISTINCT order_id) AS Total_Orders,
    SUM(revenue) AS Revenue
FROM dbo.vw_sales_analysis
GROUP BY order_status
ORDER BY Total_Orders DESC;