create database sales;
use sales;
select * from sales_data;

CREATE VIEW v_category_sales AS
SELECT Category, SUM(Sales_Amount) AS Revenue, SUM(Quantity) AS Units,
       COUNT(*) AS Orders, AVG(Sales_Amount) AS Avg_Order_Value
FROM sales_data GROUP BY Category;

CREATE VIEW v_monthly_sales AS
SELECT Year, Month_No, SUM(Sales_Amount) AS Revenue
FROM sales_data GROUP BY Year, Month_No;

-- Top 10 products
SELECT Product, SUM(Sales_Amount) AS Revenue
FROM sales_data GROUP BY Product ORDER BY Revenue DESC LIMIT 10;   -- use TOP 10 in SQL Server

SELECT Year, Month_No, SUM(Sales_Amount) AS Revenue,
       LAG(SUM(Sales_Amount)) OVER (ORDER BY Year, Month_No) AS Prev_Month
FROM sales_data GROUP BY Year, Month_No;