-- ============================================
-- STEP 1: Pehle purani tables drop karo
-- ============================================
IF OBJECT_ID('project_data', 'U') IS NOT NULL
    DROP TABLE project_data;

IF OBJECT_ID('project_final', 'U') IS NOT NULL
    DROP TABLE project_final;

-- ============================================
-- STEP 2: nvarchar table banao
-- ============================================
CREATE TABLE project_data (
    Order_ID      nvarchar(50),
    Order_Date    nvarchar(20),
    Ship_Date     nvarchar(20),
    Ship_Mode     nvarchar(50),
    Customer_Name nvarchar(100),
    Segment       nvarchar(50),
    Country       nvarchar(50),
    City          nvarchar(50),
    State         nvarchar(50),
    Region        nvarchar(50),
    Category      nvarchar(50),
    Sub_Category  nvarchar(50),
    Product_Name  nvarchar(200),
    Sales         nvarchar(20),
    Quantity      nvarchar(10),
    Discount      nvarchar(10),
    Profit        nvarchar(20)
);

-- ============================================
-- STEP 3: CSV se data import karo
-- ============================================
BULK INSERT project_data
FROM 'C:\Users\noraiz\Desktop\sample.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

-- ============================================
-- STEP 4: Sahi table banao (No Primary Key)
-- ============================================
CREATE TABLE project_final (
    Order_ID      nvarchar(50)  NULL,
    Order_Date    date          NULL,
    Ship_Date     date          NULL,
    Ship_Mode     nvarchar(50)  NULL,
    Customer_Name nvarchar(100) NULL,
    Segment       nvarchar(50)  NULL,
    Country       nvarchar(50)  NULL,
    City          nvarchar(50)  NULL,
    State         nvarchar(50)  NULL,
    Region        nvarchar(50)  NULL,
    Category      nvarchar(50)  NULL,
    Sub_Category  nvarchar(50)  NULL,
    Product_Name  nvarchar(200) NULL,
    Sales         float         NULL,
    Quantity      int           NULL,
    Discount      float         NULL,
    Profit        float         NULL
);

-- ============================================
-- STEP 5: Data copy karo sahi table mein
-- ============================================
INSERT INTO project_final
SELECT
    Order_ID,
    TRY_CONVERT(date, Order_Date, 101),
    TRY_CONVERT(date, Ship_Date, 101),
    Ship_Mode,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Region,
    Category,
    Sub_Category,
    Product_Name,
    TRY_CONVERT(float, Sales),
    TRY_CONVERT(int, Quantity),
    TRY_CONVERT(float, Discount),
    TRY_CONVERT(float, Profit)
FROM project_data;

-- ============================================
-- STEP 6: Check karo data sahi aaya
-- ============================================
SELECT TOP 10 * FROM project_final;

-- ============================================
-- QUERIES
-- ============================================

-- 1. Total Orders
SELECT COUNT(*) AS Total_Orders 
FROM project_final;

-- 2. Total Sales aur Profit
SELECT 
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM project_final;

-- 3. Category wise Sales
SELECT Category, 
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM project_final
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 4. Region wise Sales
SELECT Region, 
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM project_final
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 5. Top 5 Customers
SELECT TOP 5 Customer_Name, 
    SUM(Sales) AS Total_Sales
FROM project_final
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;

-- 6. Top 5 Cities
SELECT TOP 5 City, 
    SUM(Sales) AS Total_Sales
FROM project_final
GROUP BY City
ORDER BY Total_Sales DESC;

-- 7. Loss Wale Orders
SELECT Order_ID, Customer_Name, 
    Product_Name, Profit
FROM project_final
WHERE Profit < 0
ORDER BY Profit ASC;

-- 8. Year Wise Sales
SELECT 
    YEAR(Order_Date) AS Year, 
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM project_final
GROUP BY YEAR(Order_Date)
ORDER BY Year;

-- 9. Ship Mode wise Orders
SELECT Ship_Mode, 
    COUNT(*)   AS Total_Orders,
    SUM(Sales) AS Total_Sales
FROM project_final
GROUP BY Ship_Mode
ORDER BY Total_Orders DESC;

-- 10. Segment wise Sales
SELECT Segment, 
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM project_final
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- 11. Sub Category wise Sales
SELECT Sub_Category, 
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM project_final
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;

-- 12. Top 5 Products
SELECT TOP 5 Product_Name, 
    SUM(Sales) AS Total_Sales
FROM project_final
GROUP BY Product_Name
ORDER BY Total_Sales DESC;