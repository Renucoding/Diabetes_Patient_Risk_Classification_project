select * from diabetes.diabetic_data;

-- Q1 Why are patients missing their appointments?

select patient_nbr, count(encounter_id) as tot_encounter,
sum(number_outpatient) as outpatient_visit,
(sum(number_outpatient) - count(encounter_id)) as missed_appointment
from diabetes.diabetic_data
group by patient_nbr
order by missed_appointment desc
limit 10;

-- Q2. What factors are increasing readmission rates?

-- >30 → readmitted after 30 days
-- <30 → readmitted within 30 days
select age, count(*) as total_patient,
sum(case when readmitted = '<30' then 1 else 0 end) as readmitted_30,  # 1 using for true value & 0 for false 
round(100.0 * sum(case when readmitted <'30' then 1 else 0 end) / count(*),2) as readmit_rate
from diabetes.diabetic_data
group by age 
order by readmit_rate desc;
        
-- Q3 Which department is overbooked or underutilized?

SELECT admission_type_id, COUNT(encounter_id) AS total_admissions,
ROUND(100.0 * COUNT(encounter_id) / (SELECT COUNT(*)
FROM diabetic_data),2) AS utilization_pct
FROM diabetic_data
GROUP BY admission_type_id
ORDER BY under_utilized DESC;

-- Q4. Are we making enough from in-patient services?
-- number_outpatient and number_inpatient
select * from diabetes.diabetic_data; 

select  sum(number_inpatient) as tot_inpatient_vist,
sum(number_outpatient) as tot_outpatient,
round(1.0 * sum(number_inpatient)/ nullif(sum(number_outpatient),0),2) as inpatient_outpatient_
from diabetes.diabetic_data;

-- 5  
-- Are doctor schedules efficient? 
-- How many patients does each doctor see per day on average?  # count of patient see on per day 
select * from diabetes.diabetic_data;

select medical_specialty, round(sum(1.0 * 1) / sum(time_in_hospital), 2) as avg_pat_per_day  # 1.0 is using to check the calculation in decimal insted of int, round is use for round the figure in like 1,23 insted of 1.233333
from diabetes.diabetic_data where medical_specialty is not null
group by medical_specialty
order by avg_pat_per_day desc;
