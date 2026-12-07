create database supply_chain;
use supply_chain;

-- rename
RENAME TABLE `supply chain project`
TO supply_chain_sales;
-- 
SELECT *
FROM supply_chain_sales
LIMIT 10;
-- count
SELECT COUNT(*) AS Total_Rows
FROM supply_chain_sales;
-- check null values
SELECT
    SUM(Order_ID IS NULL) AS Missing_Order_ID,
    SUM(Sales_Channel IS NULL) AS Missing_Sales_Channel,
    SUM(Warehouse_Code IS NULL) AS Missing_Warehouse,
    SUM(Order_Date IS NULL) AS Missing_Order_Date,
    SUM(Delivery_Date IS NULL) AS Missing_Delivery_Date,
    SUM(Order_Quantity IS NULL) AS Missing_Quantity,
    SUM(Net_Sales IS NULL) AS Missing_Net_Sales,
    SUM(Profit IS NULL) AS Missing_Profit
FROM supply_chain_sales;
-- Check duplicate Order IDs
SELECT
    Order_ID,
    COUNT(*) AS Duplicate_Count
FROM supply_chain_sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;
-- Check invalid numerical values
SELECT *
FROM supply_chain_sales
WHERE Order_Quantity <= 0
   OR Unit_Cost < 0
   OR Unit_Price < 0
   OR Net_Sales < 0
   OR Total_Cost < 0
   OR Delivery_Days < 0;
-- Check discount values
SELECT *
FROM supply_chain_sales
WHERE Discount_Rate < 0
   OR Discount_Rate > 1;
-- Check date consistency
SELECT *
FROM supply_chain_sales
WHERE Procured_Date > Order_Date
   OR Order_Date > Ship_Date
   OR Ship_Date > Delivery_Date;
   
   SELECT COUNT(*) AS Incorrect_Procurement_Order
FROM supply_chain_sales
WHERE Procured_Date > Order_Date;
SELECT COUNT(*) AS Incorrect_Order_Ship
FROM supply_chain_sales
WHERE Order_Date > Ship_Date;
SELECT COUNT(*) AS Incorrect_Ship_Delivery
FROM supply_chain_sales
WHERE Ship_Date > Delivery_Date;
SELECT
    Order_ID,
    Procured_Date,
    Order_Date,
    Ship_Date,
    Delivery_Date
FROM supply_chain_sales
LIMIT 20;
SELECT
    Order_ID,
    STR_TO_DATE(Procured_Date, '%m/%d/%Y') AS Procured_Date,
    STR_TO_DATE(Order_Date, '%m/%d/%Y') AS Order_Date,
    STR_TO_DATE(Ship_Date, '%m/%d/%Y') AS Ship_Date,
    STR_TO_DATE(Delivery_Date, '%m/%d/%Y') AS Delivery_Date
FROM supply_chain_sales
LIMIT 10;
SELECT COUNT(*) AS Incorrect_Date_Sequence
FROM supply_chain_sales
WHERE STR_TO_DATE(Procured_Date, '%m/%d/%Y') > STR_TO_DATE(Order_Date, '%m/%d/%Y')
   OR STR_TO_DATE(Order_Date, '%m/%d/%Y') > STR_TO_DATE(Ship_Date, '%m/%d/%Y')
   OR STR_TO_DATE(Ship_Date, '%m/%d/%Y') > STR_TO_DATE(Delivery_Date, '%m/%d/%Y');

-- Check calculated Profit consistency
SELECT *
FROM supply_chain_sales
WHERE ABS(Profit - (Net_Sales - Total_Cost)) > 0.01;
-- Duplicate Order IDs
SELECT
    Order_ID,
    COUNT(*) AS Duplicate_Count
FROM supply_chain_sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;
-- Check invalid numeric values
SELECT *
FROM supply_chain_sales
WHERE Order_Quantity <= 0
   OR Unit_Cost < 0
   OR Unit_Price < 0
   OR Net_Sales < 0
   OR Total_Cost < 0
   OR Delivery_Days < 0;
-- Check Discount Rate
SELECT *
FROM supply_chain_sales
WHERE Discount_Rate < 0
   OR Discount_Rate > 1;
-- Check Profit Calculation
SELECT *
FROM supply_chain_sales
WHERE ABS(Profit - (Net_Sales - Total_Cost)) > 0.01;

-- queries
-- 1