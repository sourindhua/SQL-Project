use FedEx
select * from Delivery_agents
select * from Orders
select * from Routes
select * from Shipments
select * from Warehouses


select Shipment_ID, DATEDIFF(hour, Pickup_Date, Delivery_Date) as delivary_delay from Shipments
select Top 10 Route_ID, avg(Delay_Hours) as avg_delay from Shipments group by Route_ID order by avg_delay desc


SELECT Shipment_ID, Warehouse_ID, Delay_Hours, RANK() OVER ( PARTITION BY Warehouse_ID ORDER BY Delay_Hours DESC ) AS delay_rank
FROM Shipments;

select o.Delivery_Type, avg(Delay_Hours) as avg_Delay from shipments s join Orders o on s.Order_ID = o.Order_ID group by o.Delivery_Type

