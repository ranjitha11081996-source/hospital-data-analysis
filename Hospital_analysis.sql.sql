5. Hospital Patient Data Analytics
What to do: Analyze admissions, doctors, treatments.
Client Expectation: Client expects: doctor workload, patient wait time.
SQL Work: SQL tasks: joins, grouping, date calculations.



create database hospital_details;
use hospital_details;
select* from Hospital_details

SELECT admission_type,
COUNT(*) AS count_admission_type
FROM Hospital_details
GROUP BY  admission_type;

SELECT insurance_type,
SUM(treatment_cost) AS Total_amt
FROM Hospital_details
GROUP BY insurance_type;

select Patient_id, gender, age, blood_pressure,
case
when blood_pressure<120 then "Normal"
when blood_pressure between 120 and 129 then "Elevated"
when blood_pressure  between 130 and 139 then "Hypertension Stage 1"
when blood_pressure>140 then "Hypertension Stage 2"
Else "Hypertensive Crisis"
end as blood_pressure_range from Hospital_details;


select patient_id, age, heart_rate,
case
when heart_rate between 60 and 100 then "Normal"
when heart_rate between 40 and 60 then "Athelets"
when heart_rate >=100 then "Tachycardia (High HR)"
else "Bradycardia (Low HR)"
end as Heart_rate_values
from hospital_details;


