-- MySQL 8.0+ | Sample Superstore
CREATE DATABASE IF NOT EXISTS ecommerce_business_analysis;
USE ecommerce_business_analysis;
DROP TABLE IF EXISTS superstore;
CREATE TABLE superstore (
 Row_ID INT, Order_ID VARCHAR(20), Order_Date DATE, Ship_Date DATE,
 Ship_Mode VARCHAR(30), Customer_ID VARCHAR(20), Customer_Name VARCHAR(100),
 Segment VARCHAR(30), Country VARCHAR(60), City VARCHAR(80), State VARCHAR(80),
 Postal_Code INT NULL, Region VARCHAR(20), Product_ID VARCHAR(30), Category VARCHAR(40),
 Sub_Category VARCHAR(50), Product_Name VARCHAR(255), Sales DECIMAL(12,4),
 Quantity INT, Discount DECIMAL(6,4), Profit DECIMAL(12,4), Shipping_Days INT,
 Order_Year INT, Order_Month INT, Order_Month_Name VARCHAR(10),
 Order_Year_Month CHAR(7), Profit_Margin DECIMAL(12,6)
);
-- Load Dataset/Processed_Data/Cleaned_Superstore.csv.
-- Columns are loaded by position, so the CSV header "Sub-Category" maps to Sub_Category.
-- Requires local_infile enabled on the server and client; replace the path with your own.
LOAD DATA LOCAL INFILE 'Dataset/Processed_Data/Cleaned_Superstore.csv'
INTO TABLE superstore
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(Row_ID, Order_ID, Order_Date, Ship_Date, Ship_Mode, Customer_ID, Customer_Name,
 Segment, Country, City, State, Postal_Code, Region, Product_ID, Category,
 Sub_Category, Product_Name, Sales, Quantity, Discount, Profit, Shipping_Days,
 Order_Year, Order_Month, Order_Month_Name, Order_Year_Month, Profit_Margin);

-- Alternative: MySQL Workbench Table Data Import Wizard into table superstore,
-- mapping the CSV column "Sub-Category" to Sub_Category.

-- Check: should return 9994
SELECT COUNT(*) AS row_count FROM superstore;
