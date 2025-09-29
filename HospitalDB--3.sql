CREATE TABLE Patients (
    PatientID INT primary key,
    Name VARCHAR(50),
    Age INT,
    Disease VARCHAR(50),
    City VARCHAR(50)
);


INSERT INTO Patients VALUES
(1, 'Ravi', 30, 'Flu', 'Nagpur'),
(2, 'Meena', 45, 'Diabetes', 'Delhi'),
(3, 'Ali', 50, 'Hypertension', 'Mumbai'),
(4, 'Sara', 25, 'Asthma', 'Pune'),
(5, 'John', 60, 'Arthritis', 'Chennai'),
(6, 'Priya', 35, 'Migraine', 'Hyderabad'),
(7, 'Tom', 40, 'Allergy', 'Kolkata'),
(8, 'Raj', 55, 'Heart Disease', 'Bangalore'),
(9, 'Nina', 28, 'Cold', 'Ahmedabad'),
(10, 'Amit', 33, 'Fever', 'Jaipur');
select * from Patients

CREATE TABLE Doctors (
    DoctorID INT primary key,
    Name VARCHAR(50),
    Specialty VARCHAR(50),
    Experience INT,
    City VARCHAR(50),
	PatientID int,
FOREIGN KEY (patientID) REFERENCES Patients(PatientID)
);

INSERT INTO Doctors VALUES
(1, 'Dr. Sharma', 'Cardiology', 15, 'Nagpur'),
(2, 'Dr. Gupta', 'Endocrinology', 10, 'Delhi'),
(3, 'Dr. Khan', 'Neurology', 12, 'Mumbai'),
(4, 'Dr. Roy', 'Pulmonology', 8, 'Pune'),
(5, 'Dr. Das', 'Orthopedics', 14, 'Chennai'),
(6, 'Dr. Iyer', 'Dermatology', 9, 'Hyderabad'),
(7, 'Dr. Singh', 'Allergy', 11, 'Kolkata'),
(8, 'Dr. Mehta', 'General Medicine', 7, 'Bangalore'),
(9, 'Dr. Joshi', 'Pediatrics', 13, 'Ahmedabad'),
(10, 'Dr. Reddy', 'ENT', 6, 'Jaipur');
select * from Doctors

select * from Patients
join Doctors
on Patients.PatientID = Doctors.DoctorID