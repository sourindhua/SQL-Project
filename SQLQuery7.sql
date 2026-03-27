use FedEx
select * from Shipments
select * from Warehouses
select * from Orders


select r.Source_Country, AVG(Delay_Hours) as avg_Delivery_Delay from Routes r join Shipments s on r.Route_ID = s.Route_ID group by r.Source_Country

select sum(CASE when Delay_Hours = 0 then 1 else 0 END)*100.0/COUNT(*) as OnTimePercent from Shipments 

select Route_ID, AVG(Delay_Hours) as Average_Delay from Shipments group by Route_ID

select w.Warehouse_ID, (COUNT(s.Shipment_ID)*100.0/w.Capacity_per_day) as Warehouse_Utilization from Shipments s join Warehouses w on s.Warehouse_ID = w.Warehouse_ID
group by w.Warehouse_ID, w.Capacity_per_day
