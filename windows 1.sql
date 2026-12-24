-- solving 5
 use practice;
select * from insurance;
-- What are the top 5 patients who claimed the highest insurance amounts?
select  * from insurance order by claim desc limit 1,5;
-- What is the average insurance claimed by patients based on the number of children they have?
SELECT *,AVG(claim) OVER(PARTITION BY children) AS avg_claim FROM insurance;
-- What is the highest and lowest claimed amount by patients in each region?
SELECT CASE WHEN age BETWEEN 18 AND 25 THEN '18-25' WHEN age BETWEEN 26 AND 35 THEN '26-35' WHEN age BETWEEN 36 AND 45 THEN '36-45' 
WHEN age BETWEEN 46 AND 55 THEN '46-55' ELSE '56+' END AS age, COUNT(CASE WHEN smoker = 'yes' THEN PatientID END)
/ COUNT(*) * 100.00 AS smoker_percentage FROM insurance GROUP BY age ORDER BY age;
-- What is the difference between the claimed amount of each patient and the first claimed amount of that patient?
SELECT PatientID,claim,FIRST_VALUE(claim) OVER (ORDER BY PatientID) AS first_claim,claim - FIRST_VALUE(claim) OVER (ORDER BY PatientID)
 AS claim_difference FROM insurance;
-- For each patient, calculate the difference between their claimed amount and the average claimed amount
-- of patients with the same number of children.
select PatientId,claim,avg(claim) over(partition by children) ,claim-avg(claim) over(partition by children) from insurance ;
--  Show the patient with the highest BMI in each region and their respective rank.
SELECT patientID,bmi,MAX(bmi) OVER(PARTITION BY region) AS max_bmi,RANK() OVER(PARTITION BY region ORDER BY bmi DESC) AS bmi_rank FROM insurance;
--  Calculate the difference between the claimed amount of each patient and the claimed amount of the patient who has the highest BMI in their region.
select PatientID,claim-first_value (claim)over (partition by region order by bmi) from insurance;
-- For each patient, calculate the difference in claim amount between the patient and the patient with the highest claim amount among 
-- patients with the same bmi and smoker status, within the same region. Return the result in descending order difference.
select PatientId,claim,claim-first_value (claim)  over( partition by  bmi,region,smoker order by claim desc) as claimed from insurance order by claimed;
--  For each patient, find the maximum BMI value among their next three records (ordered by age).
SELECT PatientID, age,bmi,MAX(bmi) OVER(ORDER BY age ROWS BETWEEN 1 FOLLOWING AND 3 FOLLOWING) AS max_bmi_next_3
FROM insurance;
--  For each patient, find the rolling average of the last 2 claims.
SELECT PatientID,claim,AVG(claim) OVER(ORDER BY PatientID ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING) AS rolling_avg FROM insurance;
-- Find the first claimed insurance value for male and female patients, within each region order the data by patient age in ascending order, and only include patients who are non-diabetic and have a bmi value between 25 and 30.
SELECT PatientID,gender,region,age,claim,FIRST_VALUE(claim) OVER(PARTITION BY region, gender ORDER BY age ASC) AS first_claim FROM insurance
WHERE diabetic = 'No' AND bmi BETWEEN 25 AND 30 ORDER BY region, gender, age ASC;