CREATE DATABASE supply_chain_db;
USE supply_chain_db;

SHOW DATABASES;

CREATE TABLE inventory_cleaned (
    Date DATE NULL,
    SKU_ID VARCHAR(20),
    Warehouse_ID VARCHAR(20),
    Supplier_ID VARCHAR(20),
    Region VARCHAR(20),
    Units_Sold INT,
    Inventory_Level INT,
    Supplier_Lead_Time_Days INT,
    Reorder_Point INT,
    Order_Quantity INT,
    Unit_Cost DECIMAL(10,2),
    Unit_Price DECIMAL(10,2),
    Promotion_Flag TINYINT,
    Stockout_Flag TINYINT,
    Demand_Forecast DECIMAL(10,2)
);

CREATE TABLE inventory_date_analysis (
    Date DATE,
    SKU_ID VARCHAR(20),
    Warehouse_ID VARCHAR(20),
    Supplier_ID VARCHAR(20),
    Region VARCHAR(20),
    Units_Sold INT,
    Inventory_Level INT,
    Supplier_Lead_Time_Days INT,
    Reorder_Point INT,
    Order_Quantity INT,
    Unit_Cost DECIMAL(10,2),
    Unit_Price DECIMAL(10,2),
    Promotion_Flag TINYINT,
    Stockout_Flag TINYINT,
    Demand_Forecast DECIMAL(10,2)
);

SHOW TABLES;

ALTER TABLE inventory_cleaned
ADD COLUMN Estimated_Revenue DECIMAL(15,2),
ADD COLUMN Estimated_Profit DECIMAL(15,2),
ADD COLUMN Inventory_Status VARCHAR(30);

CREATE TABLE inventory_staging LIKE inventory_cleaned;

ALTER TABLE inventory_staging
MODIFY COLUMN Date VARCHAR(20) NULL;

ALTER TABLE inventory_date_analysis
ADD COLUMN Estimated_Revenue DECIMAL(15,2),
ADD COLUMN Estimated_Profit DECIMAL(15,2),
ADD COLUMN Inventory_Status VARCHAR(30);

DESCRIBE inventory_date_analysis;

UPDATE inventory_date_analysis
SET Estimated_Revenue= Units_Sold * Unit_Price;

UPDATE inventory_date_analysis
SET Estimated_Profit= (Unit_Price - Unit_Cost) * Units_Sold;

UPDATE inventory_date_analysis
SET Inventory_Status=
	CASE 
		WHEN Inventory_Level < Reorder_Point
		THEN 'Reorder Required'
        ELSE 'Sufficient Stock'
	END;

CREATE TABLE inventory_staging_dates LIKE inventory_date_analysis;

ALTER TABLE inventory_staging_dates
MODIFY COLUMN Date VARCHAR(20) NULL;

SELECT
    SKU_ID,
    Units_Sold,
    Inventory_Level,
    Reorder_Point,
    Unit_Cost,
    Unit_Price,
    Estimated_Revenue,
    Estimated_Profit,
    Inventory_Status
FROM inventory_date_analysis
LIMIT 10;

SELECT
    Inventory_Status,
    COUNT(*) AS Total_Records
FROM inventory_date_analysis
GROUP BY Inventory_Status;

SELECT *
FROM inventory_date_analysis
LIMIT 10;

SELECT COUNT(*) AS Total_Records
FROM inventory_date_analysis;

SELECT COUNT(DISTINCT SKU_ID) AS Unique_SKU_ID
FROM inventory_date_analysis;

SELECT COUNT(DISTINCT Warehouse_ID) AS Unique_Warehouse
FROM inventory_date_analysis;

SELECT COUNT(DISTINCT Supplier_ID) AS Unique_Supplier_ID
FROM inventory_date_analysis;

SELECT Region
FROM inventory_date_analysis
GROUP BY Region;

SELECT MIN(Units_Sold) AS Minimum_Units_Sold,
MAX(Units_Sold) AS Maximum_Units_Sold
FROM inventory_date_analysis;

SELECT AVG(Units_Sold) AS Average_Units_Sold
FROM inventory_date_analysis;

SELECT Region,
SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_date_analysis
GROUP BY Region;

SELECT Warehouse_ID,
SUM(Inventory_Level) AS Total_Inventory_Level
FROM inventory_date_analysis
GROUP BY Warehouse_ID;

SELECT Supplier_ID,
AVG(Supplier_Lead_Time_Days) AS Average_Supplier_Lead_Time
FROM inventory_date_analysis
GROUP BY Supplier_ID;

SELECT Region,
MAX(Unit_Price) AS Maximum_Unit_Price
FROM inventory_date_analysis
GROUP BY Region;

SELECT Warehouse_ID,
SUM(Estimated_Revenue) AS Total_Estimated_Revenue
FROM inventory_date_analysis
GROUP BY Warehouse_ID;

SELECT Region,
SUM(Estimated_Profit) AS Total_Estimated_Profit
FROM inventory_date_analysis
GROUP BY Region;

SELECT Inventory_Status,
COUNT(*) AS Total_Inventory_Status
FROM inventory_date_analysis
GROUP BY Inventory_Status;

SELECT SKU_ID,
SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_date_analysis
GROUP BY SKU_ID;

SELECT Warehouse_ID,
AVG(Inventory_Level) AS Average_Inventory_Level
FROM inventory_date_analysis
GROUP BY Warehouse_ID;

SELECT Supplier_ID,
MIN(Supplier_Lead_Time_Days) AS Minimum_Supplier_Lead_Time,
MAX(Supplier_Lead_Time_Days) AS Maximum_Supplier_Lead_Time
FROM inventory_date_analysis
GROUP BY Supplier_ID;

SELECT Region,
COUNT(*) AS Total_Region_Records
FROM inventory_date_analysis
GROUP BY Region
HAVING COUNT(*) > 10000;

SELECT Region,
SUM(Estimated_Revenue) AS Total_Estimated_Revenue
FROM inventory_date_analysis
GROUP BY Region
HAVING SUM(Estimated_Revenue) > 1000000;

SELECT SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_date_analysis;

SELECT AVG(Unit_Price) AS Average_Unit_Price
FROM inventory_date_analysis;

SELECT MIN(Inventory_Level) AS Minimum_Inventory_Level,
MAX(Inventory_Level) AS Maximum_Inventory_Level
FROM inventory_date_analysis; 

SELECT COUNT(*) AS Total_Records
FROM inventory_date_analysis
WHERE Stockout_Flag =1;

SELECT SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_date_analysis
WHERE Promotion_Flag=1;

SELECT AVG(Supplier_Lead_Time_Days) AS Average_Supplier_Lead_Time 
FROM inventory_date_analysis
WHERE Stockout_Flag=1;

SELECT Region,
SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_date_analysis
WHERE Promotion_Flag=1
GROUP BY Region;

SELECT Region,
AVG(Unit_Price) AS Average_Promotion_Unit_Price
FROM inventory_date_analysis
WHERE Promotion_Flag=1
GROUP BY Region;

SELECT Warehouse_ID,
COUNT(Stockout_Flag) AS Total_Stockout_Records
FROM inventory_date_analysis
WHERE Stockout_Flag=1
GROUP BY Warehouse_ID;

SELECT Supplier_ID,
SUM(Order_Quantity) AS Total_Stockout_Order_Quantity
FROM inventory_date_analysis
WHERE Stockout_Flag=1
GROUP BY Supplier_ID;

SELECT Warehouse_ID,
AVG(Inventory_Level) AS Average_Inventory_Level
FROM inventory_date_analysis
GROUP BY Warehouse_ID
HAVING Average_Inventory_Level > 5000;

SELECT Region,
SUM(Estimated_Profit) AS Total_Estimated_Profit
FROM inventory_date_analysis
GROUP BY Region
HAVING Total_Estimated_Profit > 500000;

SELECT Warehouse_ID,
COUNT(DISTINCT SKU_ID) AS Total_Unique_SKU_ID
FROM inventory_date_analysis
GROUP BY Warehouse_ID
HAVING Total_Unique_SKU_ID > 50;

SELECT Supplier_ID,
MAX(Unit_Price) AS Maximum_Unit_Price
FROM inventory_date_analysis
GROUP BY Supplier_ID
HAVING Maximum_Unit_Price > 100;

SELECT SKU_ID,
SUM(Estimated_Revenue) AS Total_Estimated_Revenue
FROM inventory_date_analysis
GROUP BY SKU_ID
HAVING Total_Estimated_Revenue > 100000;

SELECT Supplier_ID,
AVG(Supplier_Lead_Time_Days) AS Average_Supplier_Lead_Time
FROM inventory_date_analysis
GROUP BY Supplier_ID
HAVING Average_Supplier_Lead_Time < 5;

SELECT Warehouse_ID,
SUM(Inventory_Level) AS Total_Promotion_Inventory
FROM inventory_date_analysis
WHERE Promotion_Flag=1
GROUP BY Warehouse_ID
HAVING Total_Promotion_Inventory > 10000;

SELECT Region,Inventory_Status,
COUNT(*) AS Total_Records
FROM inventory_date_analysis
GROUP BY Region,Inventory_Status
HAVING COUNT(*) > 1000;

SELECT Region,
AVG(Estimated_Profit) AS Average_Estimated_Profit
FROM inventory_date_analysis
WHERE Stockout_Flag=1
GROUP BY Region
HAVING Average_Estimated_Profit > 500;

SELECT Supplier_ID,Region,
SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_date_analysis
WHERE Promotion_Flag=1
GROUP BY Supplier_ID,Region
HAVING Total_Units_Sold > 5000;

SELECT Supplier_ID,Warehouse_ID,
AVG(Order_Quantity) AS Average_Order_Quantity
FROM inventory_date_analysis
GROUP BY Supplier_ID,Warehouse_ID
HAVING Average_Order_Quantity > 100;

SELECT Region,Warehouse_ID,
MAX(Demand_Forecast) AS Maximum_Demand_Forecast
FROM inventory_date_analysis
GROUP BY Region,Warehouse_ID
HAVING MAX(Demand_Forecast) > 500;

SELECT Supplier_ID,Warehouse_ID,
SUM(Estimated_Profit) AS Total_Estimated_Profit
FROM inventory_date_analysis
WHERE Stockout_Flag=1
GROUP BY Supplier_ID,Warehouse_ID
HAVING Total_Estimated_Profit > 10000;

SELECT SKU_ID,Warehouse_ID,
MIN(Inventory_Level) AS Minimum_Inventory_Level
FROM inventory_date_analysis
GROUP BY SKU_ID,Warehouse_ID
HAVING Minimum_Inventory_Level < 100;

SELECT Region,
COUNT(DISTINCT Supplier_ID) AS Total_Unique_Supplier_ID
FROM inventory_date_analysis
GROUP BY Region
HAVING Total_Unique_Supplier_ID > 5;

SELECT SKU_ID,Supplier_ID,
AVG(Unit_Cost) AS Average_Unit_Cost
FROM inventory_date_analysis
GROUP BY SKU_ID,Supplier_ID
HAVING Average_Unit_Cost > 50;

SELECT Supplier_ID,Region,
SUM(Order_Quantity) AS Total_Order_Quantity
FROM inventory_date_analysis
WHERE Promotion_Flag=1 
AND Stockout_Flag=0
GROUP BY Supplier_ID,Region
HAVING Total_Order_Quantity > 1000;

SELECT Warehouse_ID,Inventory_Status,
AVG(Estimated_Revenue) AS Average_Estimated_Revenue
FROM inventory_date_analysis
WHERE Promotion_Flag=1
GROUP BY Warehouse_ID,Inventory_Status
HAVING Average_Estimated_Revenue > 5000;

SELECT 
	c.SKU_ID,
	c.Warehouse_ID,
	c.Units_Sold,
	c.Inventory_Level,
	c.Estimated_Revenue
FROM inventory_cleaned AS c
INNER JOIN  inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID;

SELECT 
	c.SKU_ID,
    c.Warehouse_ID,
    c.Units_Sold,
    c.Inventory_Level,
    c.Estimated_Revenue
FROM inventory_cleaned AS c
LEFT JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID;

SELECT 
	d.SKU_ID,
    d.Warehouse_ID,
    d.Supplier_ID,
    d.Inventory_Level,
    d.Estimated_Revenue
FROM inventory_cleaned AS c
RIGHT JOIN inventory_date_analysis AS d
ON d.SKU_ID = c.SKU_ID;

SELECT 
	c.SKU_ID,
    c.Warehouse_ID,
    c.Supplier_ID,
    c.Units_Sold,
    c.Inventory_Level
FROM inventory_cleaned AS c
LEFT JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID
WHERE d.SKU_ID IS NULL;

SELECT 
	d.SKU_ID,
    d.Warehouse_ID,
    d.Supplier_ID,
    d.Units_Sold,
    d.Inventory_Level
FROM inventory_cleaned AS c
RIGHT JOIN inventory_date_analysis AS d
ON d.SKU_ID = c.SKU_ID
WHERE c.SKU_ID IS NULL;

SELECT 
	c.SKU_ID,
    c.Warehouse_ID,
    c.Supplier_ID,
    c.Units_Sold,
    c.Inventory_Level
FROM inventory_cleaned AS c
LEFT JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID
UNION ALL
SELECT 
	d.SKU_ID,
    d.Warehouse_ID,
    d.Supplier_ID,
    d.Units_Sold,
    d.Inventory_Level
FROM inventory_cleaned AS c
RIGHT JOIN inventory_date_analysis AS d
ON d.SKU_ID = c.SKU_ID
WHERE c.SKU_ID IS NULL;

SELECT
	c.SKU_ID,
	c.Supplier_ID,
	SUM(c.Units_Sold) AS Total_Units_Sold
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID
GROUP BY c.SKU_ID,c.Supplier_ID;

SELECT 
	c.SKU_ID,
	c.Supplier_ID,
    c.Region,
    AVG(c.Supplier_Lead_Time_Days) AS Average_Supplier_Lead_Time
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
GROUP BY c.SKU_ID,c.Supplier_ID,c.Region;

SELECT 
	c.SKU_ID,
    c.Warehouse_ID,
    c.Region,
    SUM(c.Estimated_Profit) AS Total_Estimated_Profit
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID
GROUP BY c.SKU_ID,c.Warehouse_ID,c.Region;

SELECT 
	c.SKU_ID,
    c.Supplier_ID,
    c.Warehouse_ID,
    MAX(c.Demand_Forecast) AS Maximum_Demand_Forecast 
FROM inventory_cleaned AS c 
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID
GROUP BY c.SKU_ID,c.Supplier_ID,c.Warehouse_ID;

SELECT 
    c.Inventory_Status,
    c.Region,
    COUNT(*) AS Total_Records
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID
GROUP BY c.Inventory_Status,c.Region;

SELECT 
	c.Warehouse_ID,
    c.Supplier_ID,
    AVG(c.Unit_Price) AS Average_Unit_Price
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID
GROUP BY c.Warehouse_ID,c.Supplier_ID;

SELECT 
	c.Region,
    c.Inventory_Status,
    SUM(c.Order_Quantity) AS Total_Order_Quantity
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
WHERE c.Stockout_Flag =1
GROUP BY c.Region,c.Inventory_Status;

SELECT 
	c.Warehouse_ID,
    c.Region,
    AVG(c.Demand_Forecast) AS Average_Demand_Forecast
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
WHERE c.Promotion_Flag =1
GROUP BY c.Warehouse_ID,c.Region;

SELECT 
	c.Supplier_ID,
    c.Region,
    MAX(c.Unit_Cost) AS Maximum_Unit_Cost
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
WHERE c.Stockout_Flag=0
GROUP BY c.Supplier_ID,c.Region;

SELECT 
	c.Warehouse_ID,
    c.Inventory_Status,
    SUM(c.Estimated_Revenue) AS Total_Estimated_Revenue
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
WHERE c.Promotion_Flag=0
GROUP BY c.Warehouse_ID,c.Inventory_Status;

SELECT 
	c.SKU_ID,
	c.Warehouse_ID,
    AVG(c.Inventory_Level) AS Average_Inventory_Level
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
WHERE c.Stockout_Flag=1
GROUP BY c.SKU_ID,c.Warehouse_ID;

SELECT 
	c.Supplier_ID,
    c.Inventory_Status,
    SUM(c.Estimated_Profit) AS Total_Estimated_Profit
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
WHERE c.Promotion_Flag =1
GROUP BY c.Supplier_ID,c.Inventory_Status;

SELECT 
	c.Region,
	c.Warehouse_ID,
    MIN(c.Supplier_Lead_Time_Days) AS Minimum_Supplier_Lead_Time
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
WHERE c.Stockout_Flag=0
GROUP BY c.Region,c.Warehouse_ID;

SELECT 
	c.Supplier_ID,
    c.Region,
	COUNT(*) AS Total_Records
FROM inventory_cleaned AS c
INNER JOIN inventory_date_analysis AS d
ON c.SKU_ID = d.SKU_ID 
WHERE c.Inventory_Level < c.Reorder_Point
GROUP BY c.Supplier_ID,c.Region;

SELECT 	
	SKU_ID,
    COUNT(*) AS Total_Records
FROM inventory_cleaned 
GROUP BY SKU_ID
HAVING COUNT(*) > 1;

SELECT 
	SKU_ID,
    COUNT(*) AS Total_Records
FROM inventory_date_analysis 
GROUP BY SKU_ID 
HAVING COUNT(*) > 1;

SELECT 
	Date,
	SKU_ID,
    Warehouse_ID,
    Supplier_ID,
    COUNT(*) AS Total_Records
FROM inventory_cleaned 
GROUP BY Date,SKU_ID,Warehouse_ID,Supplier_ID
HAVING COUNT(*) > 1;

SELECT 
	Date,
	SKU_ID,
    Warehouse_ID,
    Supplier_ID,
    COUNT(*) AS Total_Records
FROM inventory_date_analysis 
GROUP BY Date,SKU_ID,Warehouse_ID,Supplier_ID
HAVING COUNT(*) > 1;

SELECT 
    COUNT(*) AS Matching_Total_Records
FROM inventory_cleaned AS c 
INNER JOIN inventory_date_analysis d
ON c.Date = d.Date
AND c.SKU_ID = d.SKU_ID
AND c.Warehouse_ID = d.Warehouse_ID
AND c.Supplier_ID = d.Supplier_ID;

SELECT 
    COUNT(*) AS Unmatched_Total_Records
FROM inventory_cleaned AS c 
LEFT JOIN inventory_date_analysis d
ON c.Date = d.Date
AND c.SKU_ID = d.SKU_ID
AND c.Warehouse_ID = d.Warehouse_ID
AND c.Supplier_ID = d.Supplier_ID
WHERE d.SKU_ID IS NULL;

SELECT 
    COUNT(*) AS Unmatched_Total_Records
FROM inventory_cleaned AS c 
RIGHT JOIN inventory_date_analysis d
ON c.Date = d.Date
AND c.SKU_ID = d.SKU_ID
AND c.Warehouse_ID = d.Warehouse_ID
AND c.Supplier_ID = d.Supplier_ID
WHERE c.SKU_ID IS NULL;

SELECT
	(SELECT COUNT(*) 
	 FROM inventory_cleaned) AS Cleaned_Total_Records,
	(SELECT COUNT(*)  
     FROM inventory_date_analysis) AS Date_Analysis_Total_Records;

SELECT 
	COUNT(*) AS Joined_Total_Records
FROM inventory_cleaned As c
INNER JOIN inventory_date_analysis AS d
ON c.Date = d.Date
AND c.SKU_ID = d.SKU_ID
AND c.Warehouse_ID = d.Warehouse_ID
AND c.Supplier_ID = d.Supplier_ID;

SELECT SKU_ID,
SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_cleaned
GROUP BY SKU_ID
HAVING Total_Units_Sold > (
	SELECT AVG(Units_Sold) AS Average_Units_Sold
    FROM inventory_cleaned
);
    
SELECT Warehouse_ID,
SUM(Inventory_Level) AS Total_Inventory_Level
FROM inventory_cleaned
GROUP BY Warehouse_ID
HAVING Total_Inventory_Level > (
	SELECT AVG(Warehouse_Total) 
    FROM (
		SELECT SUM(Inventory_Level) AS Warehouse_Total 
        FROM inventory_cleaned
        GROUP BY Warehouse_ID
	) AS Warehouse_Summary
);

SELECT Supplier_ID,
AVG(Supplier_Lead_Time_Days) AS Average_Lead_Time
FROM inventory_cleaned
GROUP BY Supplier_ID
HAVING Average_Lead_Time > (
	SELECT AVG(Supplier_Lead_Time_Days) AS Average_Supplier_Lead_Time
    FROM inventory_cleaned
);

SELECT Region,
SUM(Estimated_Revenue) AS Total_Estimated_Revenue
FROM inventory_cleaned
GROUP BY Region
HAVING Total_Estimated_Revenue > (
	SELECT AVG(Regions_Total)
    FROM (
		SELECT SUM(Estimated_Revenue) AS Regions_Total
        FROM inventory_cleaned
        GROUP BY Region
	) AS Region_Summary
);

SELECT SKU_ID,
SUM(Estimated_Profit) AS Total_Estimated_Profit
FROM inventory_cleaned
GROUP BY SKU_ID 
HAVING Total_Estimated_Profit > (
	SELECT AVG(SKU_ID_Total) 
    FROM (
		SELECT SUM(Estimated_Profit) AS SKU_ID_Total
        FROM inventory_cleaned
        GROUP BY SKU_ID 
	) AS SKU_ID_Summary
);

SELECT Warehouse_ID,
SUM(Inventory_Level) AS Total_Inventory_Level
FROM inventory_cleaned
GROUP BY Warehouse_ID
ORDER BY Total_Inventory_Level DESC 
LIMIT 1;

SELECT Supplier_ID,
AVG(Supplier_Lead_Time_Days) AS Average_Lead_Time 
FROM inventory_cleaned
GROUP BY Supplier_ID 
ORDER BY Average_Lead_Time ASC
LIMIT 1;

SELECT 
	SKU_ID,
    Warehouse_ID,
    Inventory_Level
FROM inventory_cleaned
WHERE Inventory_Level < (
	SELECT AVG(Inventory_Level) AS Average_Inventory_Level
    FROM inventory_cleaned
);

SELECT 
	SKU_ID,
    SUM(Units_Sold) AS Total_Units_Sold 
FROM inventory_cleaned
GROUP BY SKU_ID
HAVING Total_Units_Sold > (
	SELECT AVG(SKU_ID_Total)
    FROM (
		SELECT SUM(Units_Sold) AS SKU_ID_Total
        FROM inventory_cleaned
        GROUP BY SKU_ID
	) AS SKU_ID_Total
);

SELECT 
	Region,
    SUM(Units_Sold) AS Total_Units_Sold
FROM inventory_cleaned
GROUP BY Region
HAVING Total_Units_Sold > (
	SELECT AVG(Regions_Total) 
    FROM (
		SELECT SUM(Units_Sold) AS Regions_Total
        FROM inventory_cleaned
        GROUP BY Region
	) Regions_Total_Summary
);

SELECT 
	Supplier_ID,
    SUM(Order_Quantity) AS Total_Order_Quantity
FROM inventory_cleaned
GROUP BY Supplier_ID
HAVING Total_Order_Quantity > (
	SELECT AVG(Supplier_ID_Total) 
    FROM (
		SELECT SUM(Order_Quantity) AS Supplier_ID_Total
        FROM inventory_cleaned
        GROUP BY Supplier_ID
	) Supplier_ID_Total
);

SELECT 
	Warehouse_ID,
	COUNT(*) AS Total_Stockout_Records
FROM inventory_cleaned
WHERE Stockout_Flag=1
GROUP BY Warehouse_ID
HAVING Total_Stockout_Records > (
	SELECT AVG(Warehouse_ID_Total)
    FROM(
		SELECT COUNT(*) AS Warehouse_ID_Total
        FROM inventory_cleaned
        WHERE Stockout_Flag=1
        GROUP BY Warehouse_ID
	) Warehouse_Summary
);

WITH CTE_SKU_ID AS(
	SELECT 
		SKU_ID,
        Region,
        SUM(Estimated_Revenue) AS Total_Estimated_Revenue
        FROM inventory_cleaned
        GROUP BY SKU_ID,Region
),
CTE_Ranking AS(
	SELECT 
		SKU_ID,
        Region,
		Total_Estimated_Revenue,
        ROW_NUMBER() OVER(
			PARTITION BY Region
            ORDER BY Total_Estimated_Revenue DESC
		) AS Revenue_Rank
	FROM CTE_SKU_ID
)
SELECT 
	SKU_ID,
    Region,
    Total_Estimated_Revenue
FROM CTE_Ranking
WHERE Revenue_Rank=1;

WITH CTE_SKU_Average AS(
	SELECT 
		SKU_ID,
        AVG(Demand_Forecast) AS Average_Demand_Forecast
        FROM inventory_cleaned
        GROUP BY SKU_ID
)
SELECT 
	c.SKU_ID,
    c.Demand_Forecast
FROM inventory_cleaned AS c
INNER JOIN CTE_SKU_Average AS a
ON c.SKU_ID = a.SKU_ID
WHERE c.Demand_Forecast > a.Average_Demand_Forecast;

WITH CTE_UnitCost_Average AS(
	 SELECT 
		Supplier_ID,
        AVG(Unit_Cost) AS Average_Supplier_Unit_Cost
        FROM inventory_cleaned 
		GROUP BY Supplier_ID
)
SELECT 
	Supplier_ID,
    Average_Supplier_Unit_Cost
FROM CTE_Unitcost_Average
WHERE Average_Supplier_Unit_Cost >(
	SELECT 
		AVG(Unit_Cost) 
        FROM inventory_cleaned
);

SELECT 
	Warehouse_ID,
    SUM(Estimated_Profit) AS Total_Estimated_Profit
FROM inventory_cleaned
GROUP BY Warehouse_ID
HAVING Total_Estimated_Profit > (
	SELECT AVG(Warehouse_ID_Total) 
    FROM (
		SELECT 
			SUM(Estimated_Profit) AS Warehouse_ID_Total
		FROM inventory_cleaned
		GROUP BY Warehouse_ID
	) AS Warehouse_Summary
);

WITH CTE_Warehouse_ID AS (
	SELECT 
		Warehouse_ID,
        SUM(Estimated_Profit) AS Warehouse_Total_Profit
	FROM inventory_cleaned
    GROUP BY Warehouse_ID
)
SELECT 
	Warehouse_ID,
	Warehouse_Total_Profit
FROM CTE_Warehouse_ID
WHERE Warehouse_Total_Profit > (
	SELECT AVG(Warehouse_Total_Profit) 
    FROM (
		SELECT 
			SUM(Estimated_Profit) AS Warehouse_Total_Profit
		FROM inventory_cleaned
        GROUP BY Warehouse_ID
	) AS Warehouse_Summary
);

WITH CTE_Estimated_Revenue AS(
	SELECT 
		Region,
        SKU_ID,
        Estimated_Revenue
	FROM inventory_cleaned
),
CTE_Region_Average AS(
	SELECT 
		Region,
        AVG(Estimated_Revenue) AS Average_Region_Revenue
	FROM inventory_cleaned
    GROUP BY Region
)
SELECT 
	e.Region,
    e.SKU_ID,
    e.Estimated_Revenue
FROM CTE_Estimated_Revenue AS e
INNER JOIN CTE_Region_Average AS r
ON r.Region = e.Region
WHERE e.Estimated_Revenue > r.Average_Region_Revenue;

WITH CTE_Stockout_Records AS (
	SELECT 
		SKU_ID,
        SUM(Stockout_Flag) AS Total_Stockout_Records
	FROM inventory_cleaned
    WHERE Stockout_Flag =1
    GROUP BY SKU_ID
),
CTE_Promotion_Records AS(
    SELECT
		SKU_ID,
        SUM(Promotion_Flag) AS Total_Promotion_Records
	FROM inventory_cleaned
    WHERE Promotion_Flag=1
    GROUP BY SKU_ID
)
SELECT
	s.SKU_ID,
    s.Total_Stockout_Records,
    p.Total_Promotion_Records
FROM CTE_Stockout_Records AS s
INNER JOIN CTE_Promotion_Records AS p
ON s.SKU_ID = p.SKU_ID;

WITH CTE_Region_Profit AS (
    SELECT 
		Region,
		AVG(Estimated_Profit) AS Average_Estimated_Profit
	FROM inventory_cleaned
    GROUP BY Region
)
SELECT 
	Region,
	Average_Estimated_Profit
FROM CTE_Region_Profit
ORDER BY Average_Estimated_Profit DESC
LIMIT 1;

WITH CTE_Supplier_Performance AS (
	SELECT 
		Supplier_ID,
        AVG(Supplier_Lead_Time_Days) AS Average_Lead_Time
	FROM inventory_cleaned
    GROUP BY Supplier_ID
    HAVING Average_Lead_Time < (
		SELECT 
            AVG(Supplier_Lead_Time_Days) AS Average_Supplier_Lead_Time
		FROM inventory_cleaned
	)
),
CTE_Supplier_OrderQuantity AS (
	SELECT 
		Supplier_ID,
        SUM(Order_Quantity) AS Total_Order_Quantity
	FROM inventory_cleaned
    GROUP BY Supplier_ID
	HAVING Total_Order_Quantity > (
		SELECT AVG(Supplier_TotalOrders) 
        FROM (
			SELECT 
				Supplier_ID,
                SUM(Order_Quantity) AS Supplier_TotalOrders
			FROM inventory_cleaned
            GROUP BY Supplier_ID
		) AS Supplier_Order_Summary
	)
)
SELECT
	s.Supplier_ID,
	s.Average_Lead_Time,
    o.Total_Order_Quantity
FROM CTE_Supplier_Performance AS s
INNER JOIN CTE_Supplier_OrderQuantity AS o
ON s.Supplier_ID = o.Supplier_ID;

SELECT 
	Warehouse_ID,
    SUM(Inventory_Level) AS Warehouse_Inventory_Level,
	RANK() OVER(
        ORDER BY SUM(Inventory_Level) DESC
	) AS Warehouse_Rank
FROM inventory_cleaned
GROUP BY Warehouse_ID;

SELECT
	Supplier_ID,
    SUM(Order_Quantity) AS Supplier_Order_Quantity,
    RANK() OVER(
		ORDER BY SUM(Order_Quantity) DESC
	) AS Supplier_Rank
FROM inventory_cleaned
GROUP BY Supplier_ID;

SELECT
	Region,
    SUM(Estimated_Revenue) AS Region_Estimated_Revenue,
    RANK() OVER(
		ORDER BY SUM(Estimated_Revenue) DESC
	) AS Region_Rank
FROM inventory_cleaned
GROUP BY Region;

WITH CTE_Top3_Sales_Rank AS(
	SELECT 
		SKU_ID,
        SUM(Units_Sold) AS Total_Units_Sold,
        RANK() OVER(
			ORDER BY SUM(Units_Sold) DESC
		) AS Sales_Rank
	FROM inventory_cleaned
    GROUP BY SKU_ID
) 
SELECT * FROM CTE_Top3_Sales_Rank
WHERE Sales_Rank <=3;

WITH CTE_Bottom5_Sales_Rank AS (
	SELECT 
		SKU_ID,
        SUM(Estimated_Profit) AS Total_Estimated_Profit,
        RANK() OVER(
			ORDER BY SUM(Estimated_Profit) ASC
		) AS Profit_Rank
	FROM inventory_cleaned
    GROUP BY SKU_ID
) 
SELECT * FROM CTE_Bottom5_Sales_Rank
WHERE Profit_Rank <=5;

SELECT 
	Warehouse_ID,
	SUM(Stockout_Flag) AS Total_Stockout_Records,
	RANK() OVER(
		ORDER BY SUM(Stockout_Flag)  DESC
	) AS Stockout_Rank
FROM inventory_cleaned
GROUP BY Warehouse_ID;

SELECT 
	Date,
    SUM(Units_Sold) AS Daily_Units_Sold,
    SUM(SUM(Units_Sold)) OVER(
		ORDER BY date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW 
	) AS Running_Total_Units_Sold
FROM inventory_cleaned
GROUP BY date
ORDER BY date;

SELECT 
	Date,
    SUM(Estimated_Revenue) AS Daily_Estimated_Revenue,
    SUM(SUM(Estimated_Revenue)) OVER(
		ORDER BY date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW 
	) AS Running_Total_Estimated_Revenue
FROM inventory_cleaned
GROUP BY date
ORDER by date;

SELECT 
	SKU_ID,
    Date,
    Units_Sold,
    LAG(Units_Sold) OVER(
		PARTITION BY SKU_ID
        ORDER BY Date 
	) AS Previous_Units_Sold
FROM inventory_cleaned
ORDER BY SKU_ID,Date;

SELECT 
	SKU_ID,
    Date,
    Units_Sold,
    LEAD(Units_Sold) OVER(
		PARTITION BY SKU_ID
        ORDER BY Date
	) AS Next_Units_Sold
FROM inventory_cleaned
ORDER BY SKU_ID,Date;

SELECT 
	Region,
	SUM(Units_Sold) AS Total_Units_Sold,
	SUM(Inventory_Level) AS Total_Inventory_Level,
	SUM(Estimated_Revenue) AS Total_Estimated_Revenue,
	SUM(Estimated_Profit) AS Total_Estimated_Profit
FROM inventory_cleaned
GROUP BY Region;

SELECT 
	Warehouse_ID,
    SUM(Inventory_Level) AS Total_Inventory_Level,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Stockout_Flag) AS Total_Stockout_Records
FROM inventory_cleaned
GROUP BY Warehouse_ID;

SELECT 
	Supplier_ID,
    SUM(Order_Quantity) AS Total_Order_Quantity,
    AVG(Supplier_Lead_Time_Days) AS Average_Lead_Time
FROM inventory_cleaned
GROUP BY Supplier_ID;

SELECT 
	Inventory_Status,
    COUNT(*) AS Total_Records,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Inventory_Level) AS Total_Inventory_Level
FROM inventory_cleaned
GROUP BY Inventory_Status;
    
SELECT 
	Region,
    SUM(Units_Sold) AS Total_Units_Sold,
    SUM(Inventory_Level) AS Total_Inventory_Level,
    SUM(Order_Quantity) AS Total_Order_Quantity,
    SUM(Estimated_Revenue) AS Total_Estimated_Revenue,
    SUM(Estimated_Profit) AS Total_Estimated_Profit,
    SUM(Stockout_Flag) AS Total_Stockout_Flag,
    AVG(Supplier_Lead_Time_Days) AS Supplier_Lead_Time
FROM inventory_cleaned
GROUP BY Region;    
        


		
	
	
    
    
    