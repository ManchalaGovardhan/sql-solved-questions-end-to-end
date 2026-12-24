--  solving 1
use practice;
select * from insurance;
-- Show records of 'male' patient from 'southwest' region.
select * from insurance where gender='male' and region='southeast';
-- Show all records having bmi in range 30 to 45 both inclusive.
select * from insurance where bmi between 30 and 45;
-- Show minimum and maximum bloodpressure of diabetic patient who smokes. Make column names as MinBP and MaxBP respectively.
select min(bloodpressure) as minimun,max(bloodpressure) as max from insurance where diabetic="Yes" and smoker="Yes";
-- Find no of unique patients who are not from southwest region.
select count(distinct(PatientID)) as no_of_patients from insurance where region not in ("southeast") ;
-- Total claim amount from male smoker.
select sum(claim) as 'total_claim' from insurance where smoker='yes' and gender='male';
-- Select all records of south region.
select * from insurance where region like "south%";
-- No of patient having normal blood pressure. Normal range[90-120]  
select count(PatientID) as patient_count from insurance where bloodpressure between 90 and 120;
--  No of teint belo 17 years of age having normal blood pressure as per below formula 
-- BP normal range = 80+(age in years × 2) to 100 + (age in years × 2)
select count(PatientID) from insurance where bloodpressure >(80+(age*2)) and bloodpressure<(100+age*2); 
-- What is the average claim amount for non-smoking female patients who are diabetic?
select avg(claim) as avg_claim from insurance where smoker='no' and gender='female' and diabetic='yes';
-- Write a SQL query to update the claim amount for the patient with PatientID = 1234 to 5000.
update insurance set claim=5000  where PatientId=1234;
-- Write a SQL query to delete all records for patients who are smokers and have no children. 
delete from insurance where smoker='yes' and children=0;

