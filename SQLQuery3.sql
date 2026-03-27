use FedEx
select * from Shipments
select * from Routes

select  Route_ID, AVG(DATEDIFF(HOUR, Pickup_Date, Delivery_Date)) as actual_avg_Transit_Time from Shipments group by Route_ID
select Route_ID, AVG(Delay_Hours) as avg_Delay from Shipments group by Route_ID order by avg_Delay asc
select Route_ID, Distance_KM * 1.0 / Avg_Transit_Time_Hours AS Efficiency_Ratio from Routes order by Efficiency_Ratio asc

SELECT s.Route_ID,
COUNT(*) AS Total,
SUM(CASE WHEN s.Delay_Hours > r.Avg_Transit_Time_Hours THEN 1 ELSE 0 END)*100.0/COUNT(*) AS DelayPercent
FROM Shipments s
JOIN Routes r ON s.Route_ID = r.Route_ID
GROUP BY s.Route_ID
HAVING SUM(CASE WHEN s.Delay_Hours > r.Avg_Transit_Time_Hours THEN 1 ELSE 0 END)*100.0/COUNT(*) > 20 order by DelayPercent desc;
