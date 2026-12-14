
-- ==========================================
-- Doctor Clinic Management System
-- SQL Server Assignment
-- ==========================================

-- DATABASE CREATION

CREATE DATABASE DoctorClinicDB;
GO

USE DoctorClinicDB;
GO


-- ==========================================
-- PART 1: TABLE CREATION (DDL)
-- ==========================================

-- 1. Doctors Table

CREATE TABLE Doctors (
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    DoctorName NVARCHAR(100) NOT NULL,
    Specialization NVARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
        CHECK (Salary >= 0)
);


-- 2. Patients Table

CREATE TABLE Patients (
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    PatientName NVARCHAR(100) NOT NULL,
    Gender VARCHAR(10) NOT NULL
        CHECK (Gender IN ('Male', 'Female')),
    DateOfBirth DATE NOT NULL,
    Phone VARCHAR(20) NOT NULL
);


-- 3. Appointments Table

CREATE TABLE Appointments (
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    AppointmentStatus VARCHAR(20) NOT NULL
        CHECK (AppointmentStatus IN ('Completed', 'Scheduled', 'Cancelled')),

    CONSTRAINT FK_Appointments_Patients
        FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),

    CONSTRAINT FK_Appointments_Doctors
        FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);


-- 4. MedicalRecords Table

CREATE TABLE MedicalRecords (
    RecordID INT IDENTITY(1,1) PRIMARY KEY,
    AppointmentID INT NOT NULL,
    Diagnosis NVARCHAR(200) NOT NULL,
    Treatment NVARCHAR(200) NOT NULL,
    Notes NVARCHAR(500),

    CONSTRAINT FK_MedicalRecords_Appointments
        FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID)
);


-- 5. Payments Table

CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    AppointmentID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL
        CHECK (Amount >= 0),
    PaymentDate DATE NOT NULL,
    PaymentMethod VARCHAR(20) NOT NULL
        CHECK (PaymentMethod IN ('Cash', 'Card', 'Wallet')),

    CONSTRAINT FK_Payments_Appointments
        FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID)
);


-- ==========================================
-- PART 2: INSERT DATA (DML)
-- ==========================================

-- 1. Insert Doctors

INSERT INTO Doctors (DoctorName, Specialization, Phone, Salary)
VALUES
('Ahmed Ali', 'Cardiology', '01011111111', 15000),
('Sara Mohamed', 'Dermatology', '01022222222', 12000),
('Omar Hassan', 'Pediatrics', '01033333333', 13000),
('Mona Adel', 'Dentistry', '01044444444', 14000),
('Hany Mostafa', 'Neurology', '01055555555', 16000);


-- 2. Insert Patients

INSERT INTO Patients (PatientName, Gender, DateOfBirth, Phone)
VALUES
('Ali Mostafa', 'Male', '1995-04-12', '01111111111'),
('Nour Ahmed', 'Female', '2000-08-20', '01122222222'),
('Karim Samir', 'Male', '1988-02-15', '01133333333'),
('Salma Hany', 'Female', '1999-11-10', '01144444444'),
('Youssef Adel', 'Male', '2010-06-25', '01155555555'),
('Farida Tarek', 'Female', '1993-03-18', '01166666666');


-- 3. Insert Appointments

INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, AppointmentStatus)
VALUES
(1, 1, '2026-12-01', 'Completed'),
(2, 2, '2026-12-02', 'Scheduled'),
(3, 1, '2026-12-02', 'Completed'),
(4, 3, '2026-12-03', 'Cancelled'),
(5, 3, '2026-12-04', 'Scheduled'),
(1, 2, '2026-12-05', 'Scheduled'),
(2, 4, '2026-12-06', 'Completed');


-- 4. Insert Medical Records

INSERT INTO MedicalRecords (AppointmentID, Diagnosis, Treatment, Notes)
VALUES
(1, 'Heart Checkup', 'Medication A', 'Regular follow-up'),
(3, 'High Blood Pressure', 'Medication B', 'Monitor blood pressure'),
(7, 'Skin Allergy', 'Cream A', 'Avoid allergens');


-- 5. Insert Payments

INSERT INTO Payments (AppointmentID, Amount, PaymentDate, PaymentMethod)
VALUES
(1, 500, '2026-12-01', 'Cash'),
(2, 350, '2026-12-02', 'Card'),
(3, 600, '2026-12-02', 'Wallet'),
(5, 400, '2026-12-04', 'Cash'),
(7, 450, '2026-12-06', 'Card');


-- ==========================================
-- PART 3: SQL QUERY TASKS (DQL)
-- ==========================================


-- Question 1
-- Display the names and specializations of all doctors, ordered alphabetically by doctor name.
SELECT DoctorName, Specialization
FROM Doctors
ORDER BY DoctorName ASC;



-- Question 2
-- Display all female patients who were born after 1995-01-01.

SELECT *
FROM Patients
WHERE Gender = 'Female' AND DateOfBirth > '1995-01-01';



-- Question 3
-- Display all payments made using Cash or Card, with an amount between 350 and 500.
-- Sort the results by amount from highest to lowest.

SELECT *
FROM Payments
WHERE PaymentMethod IN ('Cash', 'Card') AND Amount BETWEEN 350 AND 500
ORDER BY Amount DESC;



-- Question 4
-- Display the top 3 highest-paid doctors. Show the doctor name, specialization, and salary.

SELECT TOP 3 DoctorName, Specialization, Salary
FROM Doctors
ORDER BY Salary DESC;



-- Question 5
-- For each appointment status, display the status and the total number of appointments.
--Show only statuses that have more than one appointment.

SELECT AppointmentStatus, COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY AppointmentStatus
HAVING COUNT(*) > 1;



-- Question 6
-- Using INNER JOIN, display each appointment with the patient name, doctor name, appointment date, and appointment status.

SELECT
    A.AppointmentID,
    P.PatientName,
    D.DoctorName,
    A.AppointmentDate,
    A.AppointmentStatus
FROM Appointments A
INNER JOIN Patients P ON A.PatientID = P.PatientID
INNER JOIN Doctors D ON A.DoctorID = D.DoctorID;



-- Question 7
-- Using INNER JOIN, display each payment with the patient name, doctor name, payment amount, and payment method.

SELECT
    P.PatientName,
    D.DoctorName,
    Pay.Amount,
    Pay.PaymentMethod
FROM Payments Pay
INNER JOIN Appointments A ON Pay.AppointmentID = A.AppointmentID
INNER JOIN Patients P ON A.PatientID = P.PatientID
INNER JOIN Doctors D ON A.DoctorID = D.DoctorID;



-- Question 8
-- Using LEFT JOIN, display all doctors and their appointments, including doctors who have never received an appointment.

SELECT
    D.DoctorName,
    A.AppointmentID,
    A.AppointmentDate,
    A.AppointmentStatus
FROM Doctors D
LEFT JOIN Appointments A ON D.DoctorID = A.DoctorID;

--> LEFT JOIN is used to display all doctors, including those who do not have any appointments.



-- Question 9
-- Using LEFT JOIN, display all patients and their appointments, including patients who have never booked an appointment.

SELECT
    P.PatientName,
    A.AppointmentID,
    A.AppointmentDate,
    A.AppointmentStatus
FROM Patients P
LEFT JOIN Appointments A ON P.PatientID = A.PatientID;

--> LEFT JOIN is used to display all patients, including those who do not have any appointments.



-- Question 10
-- Display the name of each doctor and the number of appointments assigned to them.
-- Include doctors with zero appointments and sort from the highest appointment count to the lowest.

SELECT
    D.DoctorName,
    COUNT(A.AppointmentID) AS TotalAppointments
FROM Doctors D
LEFT JOIN Appointments A ON D.DoctorID = A.DoctorID
GROUP BY D.DoctorID, D.DoctorName
ORDER BY TotalAppointments DESC;

--> LEFT JOIN is used to include all doctors when counting appointments, even doctors with zero appointments.



-- Question 11
-- Display patients who have at least one appointment but do not have a medical record for any of their appointments.


SELECT
    P.PatientID,
    P.PatientName
FROM Patients P
INNER JOIN Appointments A ON P.PatientID = A.PatientID
LEFT JOIN MedicalRecords MR ON A.AppointmentID = MR.AppointmentID
GROUP BY P.PatientID, P.PatientName
HAVING COUNT(MR.RecordID) = 0;

--> INNER JOIN is used to include only patients who have appointments.
--> LEFT JOIN is used to include appointments even if they have no medical records.
--> HAVING COUNT(MR.RecordID) = 0 filters patients with no medical records.



-- Question 12
-- Display each doctor’s name, total number of completed appointments,
-- and total payment amount collected from those completed appointments.
-- Include doctors with no completed appointments, and show zero instead of NULL where no matching records exist.

SELECT
    D.DoctorName,
    COUNT(DISTINCT A.AppointmentID) AS CompletedAppointments,
    COALESCE(SUM(Pay.Amount), 0) AS TotalPayment
FROM Doctors D
LEFT JOIN Appointments A ON D.DoctorID = A.DoctorID AND A.AppointmentStatus = 'Completed'
LEFT JOIN Payments Pay ON A.AppointmentID = Pay.AppointmentID
GROUP BY D.DoctorID, D.DoctorName
ORDER BY D.DoctorName;

--> LEFT JOIN is used to include all doctors, even those who have no completed appointments or payments.
--> COALESCE is used to display 0 instead of NULL for total payments.