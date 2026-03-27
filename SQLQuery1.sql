create database FedEx
use FedEx
select * from Delivery_agents
select * from Orders
select * from Routes
select * from Shipments
select * from Warehouses

DELETE FROM Orders
WHERE Order_ID NOT IN (
 SELECT MIN(Order_ID)
 FROM Orders
 GROUP BY Order_ID
);



update s set s.Delay_Hours = avg_Delay from Shipments s join (select Route_ID, AVG(Delay_Hours) as avg_Delay from Shipments where Delay_Hours is not null 
and Delay_Hours <> 0 group by Route_ID)r on s.Route_ID = r.Route_ID where s.Delay_Hours is null or s.Delay_Hours = 0;

select * from Shipments where Delivery_Date < Pickup_Date

select s.* from Shipments s left join Orders o on s.Order_ID = o.Order_ID 
