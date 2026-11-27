create database supplychain;
use supplychain;
select * from fact_orders;
select * from fact_inventory;
select * from dim_customer;
select * from dim_supplier;
select * from dim_warehouse;
select * from dim_product;

-- KPIs --
-- Total Orders & Sales --
Select count(﻿Order_ID) as total_orders, round(SUM(Revenue),2) AS Total_Sales from fact_orders;

-- Stock on hand --
SELECT SUM(Stock_On_Hand) AS Stock_On_Hand FROM Fact_Inventory WHERE 
Snapshot_Date = (SELECT MAX(Snapshot_Date) FROM Fact_Inventory);

-- Average Fill Rate --
SELECT concat(ROUND(SUM(CAST(Shipped_Quantity AS DECIMAL(12,2))) * 100.0/ 
NULLIF(SUM(CAST(Order_Quantity AS DECIMAL(12,2))),0),2),"%")
AS Fill_Rate_Pct from Fact_Orders;

-- On Time Delivery %--
SELECT
Concat(ROUND(
    COUNT(DISTINCT CASE
        WHEN `Delivery_Status` = 'On-time'
        THEN `﻿Order_ID`
    END) * 100.0 / COUNT(DISTINCT `﻿Order_ID`), 2),"%")
 AS On_Time_Delivery_Percentage
FROM fact_orders;



-- Top 5 cities by Orders --
select c.customer_city, count(distinct o.﻿Order_ID) as Total_orders from fact_orders o 
join dim_customer c on o.customer_id=c.﻿Customer_ID
group by c.customer_city order by Total_orders desc limit 5;

-- Order by Ship Mode --
SELECT Ship_Mode,COUNT(distinct ﻿Order_ID) AS Total_Orders FROM Fact_orders
GROUP BY Ship_Mode ORDER BY Total_Orders DESC;

-- Average Lead Time by Ship Mode--
select * from fact_orders;
select ship_mode,round(avg(processing_days+Transit_days),2) as Avg_Lead_Time from fact_orders 
group by ship_mode order by Avg_Lead_Time desc;

-- Actual Vs Forecast Demand --
SELECT
    p.category,
    SUM(f.shipped_Quantity) AS Actual_Demand,
    SUM(f.order_quantity) AS Forecast_Demand
FROM fact_orders f
JOIN dim_product p ON f.Product_ID = p.﻿Product_ID
GROUP BY p.Category order by p.category;



