-- =========================================
-- E-COMMERCE SALES ANALYSIS
-- =========================================
-- ========================================
-- create table
-- =========================================


CREATE DATABASE ecommerce_sales;

USE ecommerce_sales;

CREATE TABLE superstore (
    Row_ID INT,
    Order_ID VARCHAR(30),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(30),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    Postal_Code INT,
    Region VARCHAR(50),
    Product_ID VARCHAR(50),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(10,2)
);

DROP TABLE superstore;
SET GLOBAL local_infile = 1;

SHOW VARIABLES LIKE 'local_infile';
DROP TABLE IF EXISTS superstore;

LOAD DATA LOCAL INFILE 'C:/Users/OM RANA/OneDrive/Desktop/DAP/New folder/E-commerce Sales Analysis/Dataset/sales_data_original.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(Row_ID,
 Order_ID,
 Order_Date,
 Ship_Date,
 Ship_Mode,
 Customer_ID,
 Customer_Name,
 Segment,
 Country,
 City,
 State,
 Postal_Code,
 Region,
 Product_ID,
 Category,
 Sub_Category,
 Product_Name,
 Sales);
 
SELECT COUNT(*) AS Total_Rows
FROM superstore;

TRUNCATE TABLE superstore;
-- ========================================
-- import the sales data table from local library
-- ========================================


LOAD DATA LOCAL INFILE 'C:/Users/OM RANA/OneDrive/Desktop/DAP/New folder/E-commerce Sales Analysis/Dataset/sales_data_original.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(Row_ID,
 Order_ID,
 Order_Date,
 Ship_Date,
 Ship_Mode,
 Customer_ID,
 Customer_Name,
 Segment,
 Country,
 City,
 State,
 Postal_Code,
 Region,
 Product_ID,
 Category,
 Sub_Category,
 Product_Name,
 Sales);
 
SELECT COUNT(*) AS Total_Rows
FROM superstore;

SELECT *
FROM superstore
LIMIT 10;

Describe superstore;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore;

-- categorywise Total Sales

select 
    category,
    round(sum(sales),2) as Total_sales
from superstore
group by category
order by Total_sales desc;

-- Regionwise Total Sales

select 
    Region,
    round(sum(sales),2) as Total_sales
from superstore
group by Region
order by Total_sales desc;

-- Productwise Total Sales

select 
     Product_Name,
     Round(sum(sales),2) as Total_sales
from superstore
group by Product_Name
order by Total_sales desc
LIMIT 10;

-- Customerwise Total Sales
select 
     Customer_Name,
     Round(sum(sales),2) as Total_sales
from superstore
group by Customer_Name
order by Total_sales desc
LIMIT 10;

-- Arranging Date Formate

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Month
ORDER BY Month;

TRUNCATE TABLE superstore;

LOAD DATA LOCAL INFILE 'C:/Users/OM RANA/OneDrive/Desktop/DAP/New folder/E-commerce Sales Analysis/Dataset/sales_data_original.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    Row_ID,
    Order_ID,
    @Order_Date,
    @Ship_Date,
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    Sales
)
SET
    Order_Date = STR_TO_DATE(@Order_Date, '%d/%m/%Y'),
    Ship_Date = STR_TO_DATE(@Ship_Date, '%d/%m/%Y');
    
SELECT COUNT(*) AS Total_Rows
FROM superstore;

SELECT Order_Date, Ship_Date
FROM superstore
LIMIT 10;

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Month
ORDER BY Month;

SELECT
    YEAR(Order_Date) AS Year,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Year
ORDER BY Year;

-- percantage of yearly sales and fifference between them 
WITH yearly_sales AS (
    SELECT
        YEAR(Order_Date) AS Year,
        ROUND(SUM(Sales), 2) AS Total_Sales
    FROM superstore
    GROUP BY YEAR(Order_Date)
)
SELECT
    Year,
    Total_Sales,
    LAG(Total_Sales) OVER (ORDER BY Year) AS Previous_Year_Sales,
    ROUND(
        (Total_Sales - LAG(Total_Sales) OVER (ORDER BY Year))
        / LAG(Total_Sales) OVER (ORDER BY Year) * 100,
        2
    ) AS YoY_Growth_Percent
FROM yearly_sales
ORDER BY Year;

SELECT
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;

SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

SELECT
    State,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
    Ship_Mode,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY Ship_Mode
ORDER BY Total_Sales DESC;

SELECT
    ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS Average_Order_Value
FROM superstore;

SELECT
    ROUND(SUM(Sales) / COUNT(DISTINCT Customer_ID), 2) AS Average_Sales_Per_Customer
FROM superstore;

SELECT
    Customer_Type,
    COUNT(*) AS Number_of_Customers
FROM (
    SELECT
        Customer_ID,
        CASE
            WHEN COUNT(DISTINCT Order_ID) = 1 THEN 'One-Time Customer'
            ELSE 'Repeat Customer'
        END AS Customer_Type
    FROM superstore
    GROUP BY Customer_ID
) AS customer_orders
GROUP BY Customer_Type
ORDER BY Number_of_Customers DESC;

SELECT
    ROUND(
        SUM(CASE WHEN Order_Count > 1 THEN 1 ELSE 0 END)
        / COUNT(*) * 100,
        2
    ) AS Repeat_Customer_Percentage
FROM (
    SELECT
        Customer_ID,
        COUNT(DISTINCT Order_ID) AS Order_Count
    FROM superstore
    GROUP BY Customer_ID
) AS customer_orders;


SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore
GROUP BY
    DATE_FORMAT(Order_Date, '%Y-%m'),
    Category
ORDER BY
    Month,
    Category;







