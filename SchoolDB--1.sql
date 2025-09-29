CREATE TABLE Teachers (
    TeacherID INT PRIMARY KEY,
    Name VARCHAR(50),
    Subject VARCHAR(30),
    Experience INT,
    City VARCHAR(50)
);
INSERT INTO Teachers VALUES
(1, 'Mr. Sharma', 'Math', 10, 'Nagpur'),
(2, 'Ms. Gupta', 'English', 8, 'Delhi'),
(3, 'Mr. Khan', 'Science', 12, 'Mumbai'),
(4, 'Ms. Roy', 'History', 9, 'Pune'),
(5, 'Mr. Das', 'Geography', 11, 'Chennai'),
(6, 'Ms. Iyer', 'Biology', 7, 'Hyderabad'),
(7, 'Mr. Singh', 'Physics', 13, 'Kolkata'),
(8, 'Ms. Mehta', 'Chemistry', 6, 'Bangalore'),
(9, 'Mr. Joshi', 'Hindi', 10, 'Ahmedabad'),
(10, 'Ms. Reddy', 'Computer', 5, 'Jaipur');
select * from Teachers


CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Grade VARCHAR(10),
    City VARCHAR(50),
    TeacherID INT,
    FOREIGN KEY (TeacherID) REFERENCES Teachers(TeacherID)
);
INSERT INTO Students VALUES
(1, 'Amit', 14, '8th', 'Nagpur'),
(2, 'Sara', 13, '7th', 'Delhi'),
(3, 'John', 15, '9th', 'Mumbai'),
(4, 'Priya', 14, '8th', 'Pune'),
(5, 'Ali', 13, '7th', 'Chennai'),
(6, 'Meena', 15, '9th', 'Hyderabad'),
(7, 'Tom', 14, '8th', 'Kolkata'),
(8, 'Ravi', 13, '7th', 'Bangalore'),
(9, 'Nina', 15, '9th', 'Ahmedabad'),
(10, 'Raj', 14, '8th', 'Jaipur');
select * from Students

select * from Teachers
join students
on Teachers.teacherid = Students.studentid

