use FedEx
select * from Shipments
select * from Routes

select Shipment_ID, MAX(Delivery_Date) as Last_Date, Delivery_Status from Shipments group by Shipment_ID, Delivery_Status
select Route_ID, Delivery_Status, count(*) as No_Of from Shipments group by Route_ID, Delivery_Status 
having Delivery_Status = 'In Transit' or Delivery_Status = 'Returned'

