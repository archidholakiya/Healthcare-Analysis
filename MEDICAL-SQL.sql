use project_medical_data_history;
show tables;
select * from admissions;
select * from doctors;
select * from patients;
select * from province_names;



SET SQL_SAFE_UPDATES = 0;

select first_name,last_name,gender from patients where gender="M";
select first_name, last_name from patients where allergies is null;
select first_name from patients where first_name like 'C%';
select first_name, last_name from patients where weight between 99 and 121;
update patients set allergies = "NKA" where allergies  is null;

select concat(first_name," " ,last_name) as Patients_Names from patients;
select p.first_name, p.last_name, pn.province_name from patients p join province_names pn on p.province_id = pn.province_id;  -- innerjoin
select count(birth_date) as Total_birthdates from patients where year(birth_date) = 2010;
select first_name, last_name, height from patients where height=(select max(height) from patients);
select * from patients where patient_id in (1,45,534,879,1000);
select count(patient_id) as Total_Admissions from admissions;
select * from admissions where admission_date = discharge_date;
select count(patient_id) as Total_admissions from admissions where patient_id = 579;
select distinct(city) from patients where province_id = "NS";
select first_name,last_name,birth_date from patients where height>160 and weight>70;
select distinct(year(birth_date)) as UNIQUE_YEAR from patients order by year(birth_date) asc;
select first_name from patients group by first_name having count(*)=1;
select patient_id, first_name from patients where first_name like "S%s" and  length(first_name)>=6;
select p.patient_id,p.first_name,p.last_name from patients p join admissions adm  on p.patient_id=adm.patient_id where adm.diagnosis="dementia";
select first_name from patients order by length(first_name), first_name asc;
select sum(gender="M") as male,sum(gender="F") as female from patients;


select patient_id, diagnosis from admissions group by patient_id, diagnosis having count(*)>1;
select distinct(city),count(*) as No_of_Patients from patients group by city order by count(*) desc, city asc;


select first_name, last_name, 'Patients' as Role from patients 
UNION
select first_name,last_name, 'Doctors' as Role from doctors;
select allergies,count(*) as COUNT from patients group by allergies having allergies is not null order by count(*) desc;
select first_name, last_name, birth_date as YEAR from patients where year(birth_date) between 1969 and 1980 order by  birth_date  asc;
select concat(upper(last_name)," , ",lower(first_name)) as PATIENTS_NAME from patients order by first_name desc;

select distinct(province_id) , sum(height) as Height from patients group by province_id having sum(height) >= 7000;
select max(weight)-min(weight) as Weight_difference from patients where last_name = "Maroni";
select day(admission_date) as Day, count(*) from admissions group by day(admission_date) order by count(*) desc;
select floor(weight/10) * 10 as weight_group, count(*) as total_patients from patients group by weight_group order by weight_group desc;
 SELECT patient_id, weight, height, CASE WHEN weight / POWER(height/100, 2) >= 30 THEN 1 ELSE 0 END AS isObese FROM patients;
 
GRANT ALTER ON project_medical_data_history.* to 'dm_team4'@'106.216.80.1';

ALTER table  admissions CHANGE attending_doctor_id doctor_id int(11) ;
select p.patient_id, p.first_name, p.last_name, d.specialty from patients  p join admissions a on p.patient_id = a.patient_id 
join doctors d on a.doctor_id = d.doctor_id where a.diagnosis = "Epilepsy" and d.first_name = "Lisa";






