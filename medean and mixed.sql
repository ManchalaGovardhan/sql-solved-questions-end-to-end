-- Q1. For each medical condition, what is the average satisfaction level of drugs that are "On Label" vs "Off Label"?
SELECT Indication, label_status, AVG(satisfaction) AS avg_satisfaction FROM drug_clean GROUP BY Indication, label_status ORDER BY Indication;
-- Q2. For each drug type (RX, OTC, RX/OTC), what is the average ease of use and satisfaction of drugs priced above the median for their type?
WITH Drug_CTE AS (SELECT *, PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price) OVER(PARTITION BY drug_type) AS median_price FROM drugs) SELECT
drug_type, AVG(ease_of_use) AS avg_ease_of_use, AVG(satisfaction) AS avg_satisfaction FROM Drug_CTE WHERE price > median_price GROUP BY drug_type;
-- Q3. What is the cumulative distribution of EaseOfUse ratings for each drug type using the built-in method?
SELECT drug_type, ease_of_use, CUME_DIST() OVER(PARTITION BY drug_type ORDER BY ease_of_use) AS cumulative_distribution
FROM drugs ORDER BY drug_type DESC, cumulative_distribution DESC;
-- Q3 (Manual). Calculate cumulative distribution using ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW.
WITH Drug_CTE AS (SELECT drug_type, ease_of_use, COUNT(*) OVER(PARTITION BY drug_type) AS total_count,COUNT(*) OVER(PARTITION BY drug_type
 ORDER BY ease_of_use ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_count FROM drugs) SELECT drug_type, ease_of_use,
 ROUND(cumulative_count * 1.0 / total_count, 4) AS cumulative_distribution FROM Drug_CTE ORDER BY drug_type DESC, cumulative_distribution DESC;
-- Q4. What is the median satisfaction level for each medical condition? Show results in descending order.
WITH Median_CTE AS (SELECT medical_condition, PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY satisfaction) OVER(PARTITION BY medical_condition)
 AS median_satisfaction FROM drugs)SELECT DISTINCT medical_condition, median_satisfaction FROM Median_CTE ORDER BY median_satisfaction DESC;
-- Q5. What is the running average of drug prices for each medical condition? Show results in ascending order by medical condition and drug name.
SELECT medical_condition, drug_name, price, AVG(price) OVER(PARTITION BY medical_condition ORDER BY drug_name
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_avg_price FROM drugs ORDER BY medical_condition, drug_name;
-- Q6. What is the percentage change in the number of reviews for each drug between the previous row and current row?
WITH Review_CTE AS (SELECT drug_name, reviews, LAG(reviews) OVER(ORDER BY reviews) AS previous_reviews FROM drugs) SELECT drug_name,
 previous_reviews, reviews AS current_reviews,ROUND((reviews - previous_reviews) * 100.0 / NULLIF(previous_reviews, 0), 2) AS
 percentage_change FROM Review_CTE WHERE previous_reviews IS NOT NULL ORDER BY percentage_change DESC;
-- Q7. What is the percentage of total satisfaction for each drug type (RX, OTC, RX/OTC)? Show results in descending order.
WITH Satisfaction_CTE AS (SELECT drug_type, SUM(satisfaction) OVER() AS total_satisfaction, SUM(satisfaction) OVER(PARTITION BY drug_type)
 AS type_satisfaction FROM drugs) SELECT DISTINCT drug_type, ROUND(type_satisfaction * 100.0 / total_satisfaction, 2) AS
 percentage_of_total_satisfaction FROM Satisfaction_CTE ORDER BY drug_type DESC, percentage_of_total_satisfaction DESC;
-- Q8. What is the cumulative sum of effective ratings for each medical condition and drug form combination?
SELECT medical_condition, drug_form, drug_name, effective_rating,
SUM(effective_rating) OVER(PARTITION BY medical_condition, drug_form ORDER BY drug_name
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_effective_rating
FROM drugs ORDER BY medical_condition, drug_form, drug_name;
-- Q9. What is the rank of the average ease of use for each drug type (RX, OTC, RX/OTC)? Show results in descending order by rank and drug type.
WITH Drug_CTE AS (SELECT drug_type, AVG(ease_of_use) AS avg_ease_of_use FROM drugs GROUP BY drug_type)
SELECT drug_type, avg_ease_of_use, RANK() OVER(ORDER BY avg_ease_of_use DESC) AS ease_rank
FROM Drug_CTE ORDER BY ease_rank DESC, drug_type DESC;
-- Q10. For each medical condition, what is the average effectiveness of the top 3 most-reviewed drugs?
WITH Drug_CTE AS (SELECT medical_condition, drug_name, reviews, effectiveness,
DENSE_RANK() OVER(PARTITION BY medical_condition ORDER BY reviews DESC) AS drug_rank FROM drugs)
SELECT medical_condition, AVG(effectiveness) AS avg_effectiveness
FROM Drug_CTE WHERE drug_rank <= 3 GROUP BY medical_condition ORDER BY medical_condition;
