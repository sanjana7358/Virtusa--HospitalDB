Create Database HospitalDB;
Use HospitalDB;
-- Patients
Create Table Patients (
    patient_id int Primary key,
    patient_name varchar(50),
    age int,
    gender varchar(10)
);
-- Doctors
Create Table Doctors (
    doctor_id Int Primary key,
    Doctor_name varchar(50),
    specialization varchar(50)
);
-- Appointments
Create Table Appointments (
    appointment_id int Primary key,
    patient_id int,
    doctor_id int,
    date_of_appointment DATE,
    Foreign key (patient_id) References Patients(patient_id),
    Foreign key(doctor_id) References Doctors(doctor_id)
);
-- Treatments
Create Table Treatments (
    treatment_id int Primary key,
    patient_id int,
    diagnosis varchar(100),
    cost decimal(10,2),
    Foreign key (patient_id) References Patients(patient_id)
);
-- Inserting Patient details
Insert into Patients Values
(1,'Arun',25,'Male'),
(2,'Meena',30,'Female'),
(3,'Ravi',40,'Male'),
(4,'Kiran',28,'Male'),
(5,'Divya',35,'Female'),
(6,'Suresh',50,'Male'),
(7,'Anita',45,'Female'),
(8,'Vikram',32,'Male'),
(9,'Pooja',27,'Female'),
(10,'Rahul',38,'Male'),
(11,'Sneha',29,'Female'),
(12,'Ajay',41,'Male'),
(13,'Neha',33,'Female'),
(14,'Manoj',36,'Male'),
(15,'Kavya',26,'Female'),
(16,'Ramesh',55,'Male'),
(17,'Priya',31,'Female'),
(18,'Gokul',34,'Male'),
(19,'Lakshmi',42,'Female'),
(20,'Deepak',37,'Male'),
(21,'Anil',48,'Male'),
(22,'Swathi',24,'Female'),
(23,'Varun',39,'Male'),
(24,'Nisha',28,'Female'),
(25,'Hari',44,'Male');
-- Inserting Doctor Details
Insert into Doctors Values
(101,'Dr. Sharma','Cardiology'),
(102,'Dr. Priya','Dermatology'),
(103,'Dr. Kumar','General'),
(104,'Dr. Reddy','Orthopedic'),
(105,'Dr. John','Neurology'),
(106,'Dr. Mehta','Pediatrics'),
(107,'Dr. Ali','ENT'),
(108,'Dr. Singh','Gastroenterology'),
(109,'Dr. Roy','Oncology'),
(110,'Dr. Das','Urology');
-- Inserting Appointment Details
Insert into Appointments Values
(1,1,101,'2026-04-01'),
(2,2,102,'2026-04-02'),
(3,3,103,'2026-04-03'),
(4,4,104,'2026-04-04'),
(5,5,105,'2026-04-05'),
(6,6,106,'2026-04-06'),
(7,7,107,'2026-04-07'),
(8,8,108,'2026-04-08'),
(9,9,109,'2026-04-09'),
(10,10,110,'2026-04-10'),
(11,1,101,'2026-04-11'),
(12,2,103,'2026-04-12'),
(13,3,104,'2026-04-13'),
(14,4,105,'2026-04-14'),
(15,5,106,'2026-04-15'),
(16,6,107,'2026-04-16'),
(17,7,108,'2026-04-17'),
(18,8,109,'2026-04-18'),
(19,9,110,'2026-04-19'),
(20,10,101,'2026-04-20'),
(21,11,102,'2026-04-21'),
(22,12,103,'2026-04-22'),
(23,13,104,'2026-04-23'),
(24,14,105,'2026-04-24'),
(25,15,106,'2026-04-25');
-- Inserting Treatment Details
Insert into Treatments Values
(1,1,'Fever',500),
(2,2,'Skin Allergy',800),
(3,3,'Cold',300),
(4,4,'Fracture',2500),
(5,5,'Migraine',1500),
(6,6,'Child Fever',400),
(7,7,'Ear Pain',600),
(8,8,'Stomach Pain',700),
(9,9,'Cancer Check',5000),
(10,10,'Kidney Issue',3500),
(11,1,'Heart Checkup',2000),
(12,2,'Cold',300),
(13,3,'Back Pain',1200),
(14,4,'Headache',500),
(15,5,'Fever',450),
(16,6,'Allergy',650),
(17,7,'Sinus',900),
(18,8,'Ulcer',1100),
(19,9,'Tumor Check',4500),
(20,10,'Kidney Stone',3000),
(21,11,'Fever',500),
(22,12,'Cold',300),
(23,13,'Fracture',2200),
(24,14,'Migraine',1400),
(25,15,'Infection',800);

Select * from Patients;
Select * from Doctors;
Select * from Appointments;
Select * from Treatments;

-- Most Consulted Doctor
Select d.Doctor_name, Count(a.appointment_id) as total_visits
FROM Doctors d
JOIN Appointments a on d.doctor_id = a.doctor_id
Group by d.Doctor_name
Order by total_visits Desc;
-- Total Revenue Per Month
Select MONTH(a.date_of_appointment) AS month, sum(t.cost) AS total_revenue
from Treatments t
Join Appointments a on t.patient_id = a.patient_id
Group by MONTH(a.date_of_appointment)
Order by month;
-- Most Common Disease
Select diagnosis, Count(*) as frequency
from Treatments
Group by diagnosis
Order by frequency Desc;
-- Patient Visit Frequency
Select p.patient_name, Count(a.appointment_id) as total_visits
from Patients p
Join Appointments a on p.patient_id = a.patient_id
Group by p.patient_name
Order by total_visits Desc;
-- Doctor Performance
Select d.Doctor_name, Count(Distinct a.patient_id) as total_patients
FROM Doctors d
JOIN Appointments a on d.doctor_id = a.doctor_id
Group by d.Doctor_name
Order by total_patients Desc;

