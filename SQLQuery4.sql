use FedEx
select * from Delivery_agents
select * from Warehouses
select * from Shipments

select Top 3 s.Warehouse_ID, AVG(Delay_Hours) as avg_delay from Warehouses w join Shipments s on s.Warehouse_ID = w.Warehouse_ID group by s.Warehouse_ID 
order by s.Warehouse_ID desc
select Warehouse_ID , count(*) as Total_Shipments, sum(case when Delay_Hours > 0 then 1 else 0 End) as Delayed_Shipment from Shipments group by Warehouse_ID

SELECT 
    Warehouse_ID,
    AVG(Delay_Hours) AS Warehouse_Avg_Delay
FROM Shipments
GROUP BY Warehouse_ID
HAVING AVG(Delay_Hours) > (
    SELECT AVG(Delay_Hours)
    FROM Shipments
)

SELECT Warehouse_ID,
SUM(CASE WHEN Delay_Hours = 0 THEN 1 ELSE 0 END)*100.0/COUNT(*) AS OnTimePercent,
RANK() OVER(ORDER BY SUM(CASE WHEN Delay_Hours = 0 THEN 1 ELSE 0 END)*100.0/COUNT(*) DESC) AS RankNo
FROM Shipments
GROUP BY Warehouse_ID;

