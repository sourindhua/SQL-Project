use FedEx
select * from Delivery_agents
select * from Shipments
select * from Routes

select Agent_ID, Route_ID, SUM(case when Delay_Hours > 0 then 1 else 0 END)*100.0/COUNT(*) as On_TimePresent, RANK() over(partition by Route_ID order by 
SUM(case when Delay_Hours > 0 then 1 else 0 END)*100.0/COUNT(*) desc) as RankAgent from Shipments group by Agent_ID, Route_ID

select Agent_ID, SUM(case when Delay_Hours > 0 then 1 else 0 END)*100.0/COUNT(*) as On_TimePresent from Shipments group by Agent_ID 
HAVING SUM(CASE WHEN Delay_Hours = 0 THEN 1 ELSE 0 END)*100.0/COUNT(*) < 85;

select avg(Experience_Years) as AvgExp, avg(Avg_Rating) as AvgRating from Delivery_agents where Agent_ID in(select Top 5 Agent_ID from Shipments group by Agent_ID
order by sum(Case when Delay_Hours = 0 then 1 else 0 END)*100.0/COUNT(*) desc)

