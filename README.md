Hospital Management and Patient Analytics System (SQL Project)

Project Overview

The Hospital Management System is a SQL-based project designed to manage and analyze hospital data. It includes information about patients, doctors, appointments, and treatments, enabling efficient data handling and meaningful insights.

---

Objectives

* Manage patient and doctor records
* Track appointments and treatments
* Perform data analysis using SQL queries
* Generate insights for hospital operations

---

Features

* Store patient and doctor information
* Manage appointment scheduling
* Record treatments and diagnoses
* Analyze data using SQL queries
* Generate reports such as revenue and doctor performance

---

Technologies Used

* SQL (MySQL)
* Relational Database Management System
* Joins and Relationships
* Aggregate Functions (SUM, COUNT)
* Group By and Order By

---

Project Structure

Hospital-Management-SQL/
│
├── Hospital.sql
└── README.md
└──query1-output.sql
└──query2-output.sql
└──query3-output.sql
└──query4-output.sql
└──query5-output.sql

---

Database Schema

Tables

* Patients
* Doctors
* Appointments
* Treatments

---

How to Run

1. Create the database:

```
Create database HospitalDB;
Use HospitalDB;
```

2. Execute `schema.sql` to create tables
3. Execute `insert_data.sql` to insert sample data
4. Run `queries.sql` to perform analysis

---

Sample Queries

1.Most Consulted Doctors(query1-output.png)

```
SELECT doctor_id, COUNT(*) AS total_patients
FROM Appointments
GROUP BY doctor_id
ORDER BY total_patients DESC;
```

2.Monthly Revenue(query2-output.png)

```
SELECT MONTH(date) AS month, SUM(cost) AS total_revenue
FROM Treatments
GROUP BY MONTH(date);
```

3.Most Common Diseases(query3-output.png)

```
SELECT diagnosis, COUNT(*) AS frequency
FROM Treatments
GROUP BY diagnosis
ORDER BY frequency DESC;
```

4.Patient Visit Frequency(query4-output.png)

```
SELECT patient_id, COUNT(*) AS visits
FROM Appointments
GROUP BY patient_id;
```

5.Doctor Performance(query5-output.png)

```
SELECT doctor_id, COUNT(*) AS total_cases
FROM Treatments
GROUP BY doctor_id;
```

---

Concepts Used

* Database design and normalization
* Primary and foreign keys
* Joins and relationships
* Aggregation and grouping
* Data analysis using SQL

---

Future Enhancements

* Integration with frontend applications
* Real-time dashboards
* Patient and doctor login systems
* Cloud-based database deployment

---

Author

Sanjana B

---

Conclusion

This project demonstrates how SQL can be used to manage structured data and extract meaningful insights for improving hospital operations.
