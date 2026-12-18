CREATE DATABASE ACE081BCT051;

USE ACE081BCT051;

-- 1. Department
CREATE TABLE Department
    (Department_ID INT,
    Department_Name VARCHAR(30),
    Faculty_Name VARCHAR(30),
    Office_Location VARCHAR(30));

-- 2. Student
CREATE TABLE Student
    (Student_ID INT,
    First_Name VARCHAR(15),
    Last_Name VARCHAR(15),
    Date_Of_Birth DATE,
    Email VARCHAR(30),
    Phone VARCHAR(15),
    Admission_Date DATE);

-- 3. Program
CREATE TABLE Program
    (Program_ID INT,
    Program_Name VARCHAR(30),
    Degree_Level VARCHAR(15),
    Duration_Years TINYINT);

-- 4. Instructor
CREATE TABLE Instructor
    (Instructor_ID INT,
    First_Name VARCHAR(15),
    Last_Name VARCHAR(15),
    Email VARCHAR(30),
    Hire_Date DATE,
    Designation VARCHAR(30),
    Salary DECIMAL(10,2) CHECK (Salary > 0));

-- 5. Subject
CREATE TABLE Subject
    (Subject_ID INT,
    Subject_Code VARCHAR(15),
    Subject_Name VARCHAR(30),
    Credit_Hours TINYINT CHECK (Credit_Hours BETWEEN 1 AND 6),
    Semester_Number TINYINT CHECK (Semester_Number BETWEEN 1 AND 8));

-- 1. Department
INSERT INTO Department
(Department_ID, Department_Name, Faculty_Name, Office_Location)
VALUES
    (101,'Computer Science', 'Science & Technology', 'Block A, Room 101'),
    (205,'Information Technology', 'Science & Technology', 'Block A, Room 205'),
    (102,'Business Administration', 'Management', 'Block B, Room 102'),
    (301,'Electronics & Comm.', 'Engineering', 'Block C, Room 301');

-- 2. Student
INSERT INTO Student 
(Student_ID, First_Name, Last_Name, Date_Of_Birth, Email, Phone, Admission_Date) 
VALUES
    (1,'Aarav', 'Sharma', '2004-05-12', 'aarav.sharma@college.edu', '9841001122', '2023-08-15'),
    (2,'Sita', 'Adhikari', '2003-11-20', 'sita.adhikari@college.edu', '9841002233', '2023-08-16'),
    (3,'Rohan', 'Thapa', '2004-02-08', 'rohan.thapa@college.edu', NULL, '2023-08-18'),
    (4,'Priya', 'Gurung', '2002-07-30', 'priya.gurung@college.edu', '9851004455', '2022-09-01'),
    (5,'Bikash', 'Shrestha', '2004-09-14', 'bikash.shrestha@college.edu', '9841005566', '2024-01-10'),
    (6,'Anjali', 'Karki', '2001-03-25', 'anjali.karki@college.edu', NULL, '2024-01-12'),
    (7,'Nabin', 'Poudel', '2003-12-05', 'nabin.poudel@college.edu', '9801007788', '2022-09-05'),
    (8,'Sneha', 'Rai', '2004-06-19', 'sneha.rai@college.edu', '9841008899', '2024-01-15');

-- 3. Program
INSERT INTO Program 
(Program_ID, Program_Name, Degree_Level, Duration_Years) 
VALUES
    (999,'BSc CSIT', 'Bachelor', 4),
    (998,'BCA', 'Bachelor', 4),
    (997,'BBA', 'Bachelor', 4),
    (996,'MSc Computer Science', 'Master', 2);

-- 4. Instructor
INSERT INTO Instructor 
(Instructor_ID, First_Name, Last_Name, Email, Hire_Date, Designation, Salary)
VALUES
    (1,'Ramesh', 'Bhattarai', 'ramesh.b@college.edu', '2018-03-10', 'Professor', 95000),
    (2,'Sunita', 'Joshi', 'sunita.j@college.edu', '2020-07-15', 'Associate Professor', 78000),
    (3,'Deepak', 'Koirala', 'deepak.k@college.edu', '2021-01-20', 'Lecturer', 60000),
    (4,'Meena', 'Pandey', 'meena.p@college.edu', '2019-11-01', 'Associate Professor', 80000),
    (5,'Suresh', 'Maharjan', 'suresh.m@college.edu', '2022-08-12', 'Lecturer', 55000),
    (6,'Kavita', 'Regmi', 'kavita.r@college.edu', '2023-02-01', 'Assistant Lecturer', 48000);

-- 5. Subject
INSERT INTO Subject 
(Subject_ID, Subject_Code, Subject_Name, Credit_Hours, Semester_Number) 
VALUES
    (1001,'CSC101', 'Introduction to Programming', 3, 1),
    (2004,'CSC204', 'Database Management Systems', 4, 3),
    (3001,'CSC301', 'Operating Systems', 3, 5),
    (1005,'BIT105', 'Web Technology', 3, 2),
    (2008,'BIT208', 'Computer Networks', 4, 4),
    (1002,'MGT102', 'Principles of Management', 3, 1),
    (2010,'MGT210', 'Financial Accounting', 4, 3);

-- Select All
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Program;
SELECT * FROM Instructor;
SELECT * FROM Subject;

-- Department Primary Key
ALTER TABLE Department
ADD CONSTRAINT PK_Department
PRIMARY KEY (Department_ID);

-- Student Primary Key
ALTER TABLE Student
ADD CONSTRAINT PK_Student
PRIMARY KEY (Student_ID);

-- Program Primary Key
ALTER TABLE Program
ADD CONSTRAINT PK_Program
PRIMARY KEY (Program_ID);

-- Instructor Primary Key
ALTER TABLE Instructor
ADD CONSTRAINT PK_Instructor
PRIMARY KEY (Instructor_ID);

-- Subject Primary Key
ALTER TABLE Subject
ADD CONSTRAINT PK_Subject
PRIMARY KEY (Subject_ID);


ALTER TABLE Subject
RENAME COLUMN Subject_Code TO Code;
ALTER TABLE Subject
RENAME COLUMN Subject_Name TO Name;
SELECT * FROM Subject;

TRUNCATE TABLE Program;

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Program;
SELECT * FROM Instructor;
SELECT * FROM Subject;

