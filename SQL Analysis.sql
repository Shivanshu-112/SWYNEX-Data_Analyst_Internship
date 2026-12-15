CREATE DATABASE Cafe_Data;
USE Cafe_Data;
SELECT * FROM Cafe_Sales_data;
SELECT COUNT(*) FROM Cafe_Sales_data;
DESCRIBE Cafe_Sales_data;
SELECT Item, Quantity, Total_Spent FROM Cafe_Sales_data;
SELECT * FROM Cafe_Sales_data LIMIT 10;
SELECT * FROM Cafe_Sales_data WHERE Item = "Pizza" AND Quantity >2;
SELECT * FROM Cafe_Sales_data ORDER BY Quantity ASC;
SELECT * FROM Cafe_Sales_data ORDER BY Quantity DESC;
SELECT Item, SUM(Quantity) AS Total_Quantity FROM Cafe_Sales_data GROUP BY Item;
SELECT Item, AVG(Total_Spent) AS Average_Spending FROM Cafe_Sales_data GROUP BY Item;
SELECT Payment_Method, COUNT(*) AS Total_Transactions FROM Cafe_Sales_data GROUP BY Payment_Method;

-- Average spending se zyada spending wale transactions 
SELECT * FROM Cafe_Sales_data WHERE Total_Spent > (SELECT AVG(Total_Spent) FROM Cafe_Sales_data);

-- Highest spending transaction
SELECT * FROM Cafe_Sales_data WHERE Total_Spent = (SELECT MAX(Total_Spent) FROM Cafe_Sales_data);

-- Calculate total cafe sales
SELECT SUM(Total_Spent) AS Total_Revenue FROM Cafe_Sales_data;

-- Calculate average spending
SELECT AVG(Total_Spent) AS Average_Spending FROM Cafe_Sales_data;

-- Count total transactions
SELECT COUNT(*) AS Total_Transactions FROM Cafe_Sales_data;

-- Find maximum spending
SELECT MAX(Total_Spent) AS Highest_Spending FROM Cafe_Sales_data;

-- Find minimum spending
SELECT MIN(Total_Spent) AS Lowest_Spending FROM Cafe_Sales_data;

-- Create Sales Summary View
CREATE VIEW Cafe_Sales_Summary AS
SELECT
    Item,
    SUM(Quantity) AS Total_Quantity,
    SUM(Total_Spent) AS Total_Revenue
FROM Cafe_Sales_data
GROUP BY Item;
SELECT * FROM Cafe_Sales_Summary;

-- Create Highest Spending View
CREATE VIEW High_Spending_View AS SELECT * FROM Cafe_Sales_data WHERE Total_Spent >= 20;
SELECT * FROM High_Spending_View;

SHOW FULL TABLES WHERE TABLE_TYPE = 'VIEW';

-- Indexes & Query Optimization

CREATE INDEX idx_cafe_item ON Cafe_Sales_data (Item(50));
CREATE INDEX idx_payment_method ON Cafe_Sales_data (Payment_Method(50));
SHOW INDEXES FROM Cafe_Sales_data;