# 🏥 Doctor Clinic Management System

A relational database project built using **Microsoft SQL Server** to manage the main operations of a doctor clinic, including doctors, patients, appointments, medical records, and payments.

## 📊 Project Overview

The goal of this project is to design and implement a relational database that organizes clinic data and makes it possible to retrieve useful information through SQL queries.

The database consists of five related tables connected through primary keys and foreign keys to maintain data relationships and integrity.

## 🗂️ Database Structure

The project includes the following tables:

| Table | Description |
|---|---|
| `Doctors` | Stores doctors' names, specializations, phone numbers, and salaries. |
| `Patients` | Stores patients' personal information and contact details. |
| `Appointments` | Connects patients with doctors and stores appointment dates and statuses. |
| `MedicalRecords` | Stores diagnoses, treatments, and notes related to appointments. |
| `Payments` | Stores payment amounts, dates, and payment methods for appointments. |

## 📐 Database Diagrams

### Entity Relationship Diagram (ERD)

![Entity Relationship Diagram](EDR%20Diagram.png)

### Relational Schema Mapping

![Relational Schema Mapping](Relational%20Mapping.png)

## 🛠️ Tools & Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL

## 💻 SQL Concepts Implemented

### 1. DDL – Data Definition Language

- Creating the database and tables.
- Defining Primary Keys and Foreign Keys.
- Applying `NOT NULL` and `CHECK` constraints.
- Using `IDENTITY` for automatically generated IDs.

### 2. DML – Data Manipulation Language

- Inserting records into database tables.
- Managing sample data across related tables.

### 3. DQL – Data Query Language

- Filtering and sorting records using `WHERE` and `ORDER BY`.
- Limiting results using `TOP`.
- Grouping and filtering aggregated results using `GROUP BY` and `HAVING`.
- Combining related data using `INNER JOIN` and `LEFT JOIN`.
- Using aggregate functions such as `COUNT` and `SUM`.
- Handling `NULL` values using `COALESCE`.

## 📌 SQL Queries

The project includes 12 SQL queries covering:

1. Displaying doctors' names and specializations alphabetically.
2. Filtering female patients based on date of birth.
3. Retrieving Cash or Card payments within a specific amount range.
4. Finding the top 3 highest-paid doctors.
5. Counting appointments by status.
6. Displaying appointments with patient and doctor details using `INNER JOIN`.
7. Displaying payments with related patient and doctor details using `INNER JOIN`.
8. Displaying all doctors and their appointments using `LEFT JOIN`.
9. Displaying all patients and their appointments using `LEFT JOIN`.
10. Counting appointments for each doctor, including doctors with zero appointments.
11. Finding patients who have appointments but no medical records for any of their appointments.
12. Calculating completed appointment counts and total payments collected for each doctor.

## 🚀 How to Run

1. Open **SQL Server Management Studio (SSMS)**.
2. Open the SQL script: `DoctorClinicDB.sql`.
3. Execute the script in SQL Server.
4. The script creates the `DoctorClinicDB` database, creates all tables, inserts sample data, and executes the 12 queries.

**Note:** The script starts with `CREATE DATABASE DoctorClinicDB`. If a database with this name already exists, use a fresh database or remove the existing one before running the full script. Avoid rerunning the INSERT statements on an already populated database, as this will insert duplicate records.

## 📚 Learning Outcomes

Through this project, I strengthened my understanding of:

- Relational database design and table relationships.
- Primary Keys, Foreign Keys, and database constraints.
- SQL commands (DDL, DML, and DQL).
- Data retrieval and filtering techniques.
- Joining multiple related tables.
- Grouping and aggregating data.
- Handling missing values in SQL queries.

This project provided practical experience in applying SQL concepts to a real-world-inspired clinic management scenario.

---

## 👨‍💻 Author

**John Gerges**

- 📧 Email: [johngwanes@gmail.com](mailto:johngwanes@gmail.com)
- 🔗 LinkedIn: [John Gerges](https://www.linkedin.com/in/john-gerges-a59592336/)

## 🎓 Course Information

**Course:** Data Analysis Course

**Training Provider:** Instant Software Solutions

---
