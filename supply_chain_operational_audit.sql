-- ==========================================
-- QUERY 1: Unfulfilled Demand & Revenue Gap
-- ==========================================
WITH Demand_Gap AS (
    SELECT 
        SKU_ID,
        Region,
        SUM(Demand_Forecast - Units_Sold) AS Missed_Units,
        SUM((Demand_Forecast - Units_Sold) * Unit_Price) AS Lost_Revenue
    FROM supply_chain_dataset
    WHERE Units_Sold < Demand_Forecast
    GROUP BY SKU_ID, Region
)
SELECT 
    SKU_ID, 
    Region, 
    Missed_Units, 
    ROUND(Lost_Revenue, 2) AS Lost_Revenue
FROM Demand_Gap
ORDER BY Lost_Revenue DESC
LIMIT 10;

-- ==========================================
-- QUERY 2: Over-Buffered / Excess Safety Stock
-- ==========================================
SELECT 
    SKU_ID,
    ROUND(AVG(Units_Sold), 1) AS Avg_Daily_Sales,
    ROUND(AVG(Supplier_Lead_Time_Days), 1) AS Avg_Lead_Time,
    ROUND(AVG(Units_Sold) * AVG(Supplier_Lead_Time_Days), 0) AS Required_Safety_Stock,
    MAX(Reorder_Point) AS Current_Reorder_Point,
    MAX(Reorder_Point) - ROUND(AVG(Units_Sold) * AVG(Supplier_Lead_Time_Days), 0) 
    AS Excess_Buffer_Units
FROM supply_chain_dataset
GROUP BY SKU_ID
HAVING Current_Reorder_Point > (Required_Safety_Stock * 2)
ORDER BY Excess_Buffer_Units DESC
LIMIT 10;


-- ==========================================
-- QUERY 3: capital tied up in dead stock
-- ==========================================
WITH inventory_Health AS (
    SELECT 
        SKU_ID, 
        Warehouse_ID,
        ROUND(AVG(Inventory_Level * Unit_Cost), 2) AS avg_cash_tiedup,
        ROUND(AVG(Inventory_Level) / NULLIF(AVG(Units_Sold), 0), 1) AS days_of_supply
    FROM supply_chain_dataset
    GROUP BY SKU_ID, Warehouse_ID
)
SELECT *
FROM inventory_Health
ORDER BY avg_cash_tiedup DESC
LIMIT 10;

     
-- ===============================================================
-- QUERY 4:   Supplier Reliability & Lead Time Ranking
-- ===============================================================
SELECT 
    Region,
    Supplier_ID,
    ROUND(AVG(Supplier_Lead_Time_Days), 1) AS Avg_Lead_Time,
    SUM(Stockout_Flag) AS Total_Stockout_Incidents,
    RANK() OVER (PARTITION BY Region ORDER BY AVG(Supplier_Lead_Time_Days) ASC) AS Speed_Rank
FROM supply_chain_dataset
GROUP BY Region, Supplier_ID;


















