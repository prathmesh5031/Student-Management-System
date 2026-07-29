-- Student Course Enrollment and Progress Management System
CREATE DATABASE Student_Course_Management;
USE Student_Course_Management;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Category VARCHAR(50),
    Price INT
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE Progress (
    ProgressID INT PRIMARY KEY,
    EnrollmentID INT,
    CompletionPercent DECIMAL(5,2),
    LastAccessDate DATE,
    FOREIGN KEY (EnrollmentID) REFERENCES Enrollments(EnrollmentID)
);

INSERT INTO Students VALUES
(101,'Prathmesh Shinde','prathmesh@email.com','Pune'),
(102,'Rahul Patil','rahul@email.com','Mumbai'),
(103,'Sneha Joshi','sneha@email.com','Nashik'),
(104,'Aditi Kulkarni','aditi@email.com','Pune'),
(105,'Rohit Pawar','rohit@email.com','Satara');

INSERT INTO Courses VALUES
(1,'SQL Fundamentals','Database',3000),
(2,'Python Programming','Programming',4500),
(3,'Data Analytics','Analytics',6000);

INSERT INTO Enrollments VALUES
(1,101,1,'2026-07-01'),
(2,102,2,'2026-07-03'),
(3,103,3,'2026-07-04'),
(4,104,2,'2026-07-05'),
(5,105,1,'2026-07-06');

INSERT INTO Progress VALUES
(1,1,90,'2026-07-20'),
(2,2,75,'2026-07-21'),
(3,3,85,'2026-07-22'),
(4,4,60,'2026-07-23'),
(5,5,95,'2026-07-24');

-- Sample Queries

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT * FROM Progress;

SELECT s.Name,c.CourseName
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
JOIN Courses c ON e.CourseID=c.CourseID;

SELECT c.CourseName,COUNT(*) AS TotalStudents
FROM Enrollments e
JOIN Courses c ON e.CourseID=c.CourseID
GROUP BY c.CourseName;

SELECT s.Name,p.CompletionPercent
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
JOIN Progress p ON e.EnrollmentID=p.EnrollmentID
WHERE p.CompletionPercent>=80;

DELIMITER $$
CREATE PROCEDURE GetStudentProgress(IN p_student INT)
BEGIN
SELECT s.Name,c.CourseName,p.CompletionPercent
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
JOIN Courses c ON e.CourseID=c.CourseID
JOIN Progress p ON e.EnrollmentID=p.EnrollmentID
WHERE s.StudentID=p_student;
END$$
DELIMITER ;

CALL GetStudentProgress(101);
