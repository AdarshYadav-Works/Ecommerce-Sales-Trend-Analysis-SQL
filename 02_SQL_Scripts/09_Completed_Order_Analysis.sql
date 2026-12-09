USE Ecommerce_Sales_Analysis;
GO
-- Supplemental: completed orders only; not realized net revenue.
SELECT CAST(SUM(revenue) AS DECIMAL(19,2)) AS Total_Revenue, COUNT(DISTINCT order_id) AS Total_Orders, COUNT(DISTINCT customer_id) AS Total_Customers, COUNT(DISTINCT product_id) AS Total_Products, SUM(CAST(quantity AS BIGINT)) AS Total_Units, CAST(SUM(cost) AS DECIMAL(19,2)) AS Total_Cost, CAST(SUM(profit) AS DECIMAL(19,2)) AS Total_Profit, CAST(SUM(revenue)/NULLIF(COUNT(DISTINCT order_id),0) AS DECIMAL(19,2)) AS Average_Order_Value, CAST(SUM(profit)*100.0/NULLIF(SUM(revenue),0) AS DECIMAL(10,2)) AS Profit_Margin_Pct FROM dbo.vw_sales_analysis WHERE order_status='completed';
SELECT month_start, CAST(SUM(revenue) AS DECIMAL(19,2)) AS Completed_Order_Value, COUNT(DISTINCT order_id) AS Completed_Orders FROM dbo.vw_sales_analysis WHERE order_status='completed' AND order_date IS NOT NULL GROUP BY month_start ORDER BY month_start;
