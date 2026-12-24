-- solving 2
-- Find out the average sleep duration of top 15 male candidates who's sleep duration are equal to 7.5 or greater than 7.5.
select avg(`sleep duration`) from (select * from  sleep where Gender="Male" and `sleep duration`>=7.5 order by `sleep duration`  desc limit 15) as t ;
-- Show avg deep sleep time for both gender. Round result at 2 decimal places.
select avg(round((`sleep duration`*`Deep sleep percentage` )/100,2)) as sleep_time from sleep group by Gender  ;
-- Find out the lowest 10th to 30th light sleep percentage records where deep sleep percentage values are between 25 to 45. Display age, 
-- light sleep percentage and deep sleep percentage columns only.
select age,`light sleep percentage`,`deep sleep percentage` from sleep where
 `Deep sleep percentage`between 25 and 45 order by  `Light sleep percentage` asc limit 10,20;
-- Group by on exercise frequency and smoking status and show average deep sleep time, average light sleep time and avg rem sleep time.
 select `smoking status`,`exercise frequency`, avg( `sleep duration` * `Deep sleep percentage` / 100), 
 avg(`sleep duration` * `light sleep percentage` / 100),avg( `sleep duration` * `rem sleep percentage`) / 100 
 from sleep group by `Exercise frequency` ,`smoking status`;
 -- Group By on Awekning and show AVG Caffeine consumption, AVG Deep sleep time and AVG Alcohol consumption
 -- only for people who do exercise atleast 3 days a week.
 -- Show result in descending order awekenings
SELECT Awakenings,ROUND(AVG(`Caffeine consumption`), 2) AS Avg_Caffeine,ROUND( avg( `sleep duration` * `Deep sleep percentage` / 100), 2) AS Avg_Deep_Sleep,
    ROUND(AVG(`Alcohol consumption`), 2) AS Avg_Alcohol FROM sleep WHERE `Exercise frequency` >= 3 GROUP BY Awakenings ORDER BY Awakenings DESC;
-- Display those power stations which have average 'Monitored Cap.(MW)' (display the values)
-- between 1000 and 2000 and the number of occurance of the power stations (also display these values) are greater than 200.
-- Also sort the result in ascending order.
SELECT `Power Station`, AVG(`Monitored Cap.(MW)`) AS Avg_Capacity,COUNT(`Power Station`) AS Occurrences  FROM powergeneration GROUP BY `Power Station`
HAVING AVG(`Monitored Cap.(MW)`) BETWEEN 1000 AND 2000 AND COUNT(`Power Station`) > 200 ORDER BY `Power Station` ASC;
-- Display top 10 lowest "value" State names of which the Year either belong to 2013 or 2017 or 2021 and 
-- type is 'Public In-State'. Also the number of occurance should be between 6 to 10. Display the average value upto 2 decimal places,
-- state names and the occurance of the states.
SELECT State, ROUND(AVG(Value), 2) AS Avg_Value,COUNT(*) AS Occurrences FROM `nces330_20 (2)` WHERE Year IN (2013, 2017, 2021)AND Type = 'Public In-State'
GROUP BY State HAVING COUNT(*) BETWEEN 6 AND 10 ORDER BY Avg_Value ASC LIMIT 10;
-- Best state in terms of low education cost (Tution Fees) in 'Public' type university.
select State,Value from `nces330_20 (2)` where Value=(select min(Value) from `nces330_20 (2)` where Type="Public In-State") and Type="Public In-State";
-- 2nd Costliest state for Private education in year 2021. Consider, Tution and Room fee both.
select State,Value from `nces330_20 (2)` where Value=(select Value from `nces330_20 (2)` where Type="Private" order by Value desc limit 2,1) 
 and Type="private" and Year=2021;
-- Display total and average values of Discount_offered for all the combinations of 'Mode_of_Shipment' (display this feature)
-- and 'Warehouse_block' (display this feature also) for all male ('M') and 'High' Product_importance. Also sort the values in descending 
-- order of Mode_of_Shipment and ascending order of Warehouse_block.
 SELECT Mode_of_Shipment,Warehouse_block, SUM(Discount_offered) AS Total_Discount,ROUND(AVG(Discount_offered), 2) AS Avg_Discount FROM shipping_ecommerce
WHERE Gender = 'M' AND Product_importance = 'High' GROUP BY Mode_of_Shipment,Warehouse_blockORDER order by  Mode_of_Shipment DESC, Warehouse_block ASC;