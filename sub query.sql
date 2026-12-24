-- solving 4
use practice;
select * from athlete_events;
-- Display the names of athletes who won a gold medal in the 2008 Olympics and whose height is greater
-- than the average height of all athletes in the 2008 Olympics.
select Name from athlete_events where medal="gold" and year=2008 and height>(select avg(height) from athlete_events where year=2008);
-- Display the names of athletes who won a medal in the sport of basketball in the 2016 Olympics and whose weight 
-- is less than the average weight of all athletes who won a medal in the 2016 Olympics.
select Name from athlete_events where medal is not null and sport="basketball" and year=2016 and weight <(select avg(weight) from 
athlete_events where year=2016 and medal is not null );     
-- Display the names of all athletes who have won a medal in the sport of swimming in both the 2008 and 2016 Olympics.
select name from athlete_events where sport="swimming"  and medal is not null and  year=2008 and name in (select name from 
athlete_events where sport="swimming"  and medal is not null and  year=2016); 
-- Display the names of all countries that have won more than 50 medals in a single year.
SELECT Team,Year,COUNT(Medal) AS total_medals FROM athlete_events WHERE Medal IS NOT NULL GROUP BY Team, Year HAVING COUNT(Medal) > 50
 ORDER BY year desc,total_medals DESC;
-- Display the names of all athletes who have won medals in more than one sport in the same year.
select name,year ,count(distinct sport) as medals from athlete_events where medal is not null group by year,name having count(distinct sport) >1;
-- What is the average weight difference between male and female athletes in the Olympics who have won a medal in the same event?
SELECT Year, Event,AVG(CASE WHEN Sex = 'M' THEN Weight END) -AVG(CASE WHEN Sex = 'F' THEN Weight END) AS weight_difference FROM 
athlete_events WHERE Medal IS NOT NULL AND Weight IS NOT NULL GROUP BY Year, Event;
select * from insurance; 
-- How many patients have claimed more than the average claim amount for patients who are smokers and have at least one child,
-- and belong to the southeast region?
select count(patientID) from insurance where claim>(select avg(claim) from insurance where smoker="yes" and children>=1 and region="southeast") ;
 -- How many patients have claimed more than the average claim amount for patients who are not smokers and have a BMI
 -- greater than the average BMI for patients who have at least one child?
 select count(PatientID) from insurance where claim>(select avg(claim) from insurance where smoker='no' and bmi>( select avg(bmi) 
 from insurance where children>=1));
 -- How many patients have claimed more than the average claim amount for patients who have a BMI greater than the 
 -- average BMI for patients who are diabetic, have at least one child, and are from the southwest region?
 SELECT COUNT(patientID) FROM insurance WHERE claim > (SELECT AVG(claim) FROM insurance WHERE BMI > (SELECT AVG(BMI) FROM insurance
WHERE diabetic = 'yes'AND children >= 1 AND region = 'southwest'));
-- What is the difference in the average claim amount between patients who are smokers and patients who are non-smokers, and have the same BMI and number of children?
select bmi,children ,avg(case when smoker="yes" then claim end)- avg(case when smoker="no" then claim end)  from insurance group by bmi,children;