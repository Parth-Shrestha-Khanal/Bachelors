USE ACE081BCT051;

-- 6. Enrollment
CREATE TABLE Enrollment
    (Enrollment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Student_ID INT NOT NULL,
    Subject_ID INT NOT NULL,
    Enrollment_Date DATE NOT NULL DEFAULT (CURRENT_DATE),
    Grade VARCHAR(5) NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Enrolled'
        CHECK (Status IN ('Enrolled', 'Completed', 'Withdrawn')),
    CONSTRAINT FK_Enrollment_Student
        FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID),
    CONSTRAINT FK_Enrollment_Subject
        FOREIGN KEY (Subject_ID)
        REFERENCES Subject(Subject_ID),
    CONSTRAINT UQ_Enrollment
        UNIQUE (Student_ID, Subject_ID));

-- 7. BookLoan
CREATE TABLE Book_Loan
    (Loan_ID INT PRIMARY KEY AUTO_INCREMENT,
    Book_Title VARCHAR(150) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Student_ID INT NOT NULL,
    Issue_Date DATE NOT NULL,
    Due_Date DATE NOT NULL,
    Return_Date DATE NULL,
    Fine_Amount DECIMAL(8,2) NOT NULL DEFAULT 0.00
        CHECK (Fine_Amount >= 0),
    CONSTRAINT FK_Book_Loan_Student
        FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID),
    CONSTRAINT CHK_Book_Loan_Due
        CHECK (Due_Date >= Issue_Date),
    CONSTRAINT CHK_Book_Loan_Return
        CHECK (Return_Date IS NULL OR Return_Date >= Issue_Date));

-- 8. Guardian
CREATE TABLE Guardian
    (Guardian_ID INT AUTO_INCREMENT PRIMARY KEY,
    Guardian_Name VARCHAR(60) NOT NULL,
    Guardian_Relation VARCHAR(30) NOT NULL,
    Emergency_Contact VARCHAR(20) NOT NULL,
    Student_ID INT NOT NULL,
    CONSTRAINT FK_Guardian_Student
        FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID),
    CONSTRAINT UQ_Guardian
        UNIQUE (Emergency_Contact));

-- 3. Program
INSERT INTO Program 
(Program_ID, Program_Name, Degree_Level, Duration_Years) 
VALUES
    (999,'BSc CSIT', 'Bachelor', 4),
    (998,'BCA', 'Bachelor', 4),
    (997,'BBA', 'Bachelor', 4),
    (996,'MSc Computer Science', 'Master', 2);

-- 6. Enrollment
INSERT INTO Enrollment
(Student_ID, Subject_ID, Enrollment_Date, Grade, Status)
VALUES
    (1, 1001, '2023-08-20', 'A', 'Completed'),
    (1, 2004, '2024-08-10', NULL, 'Enrolled'),
    (2, 1001, '2023-08-20', 'A-', 'Completed'),
    (2, 3001, '2025-01-15', NULL, 'Enrolled'),
    (3, 1005, '2023-08-22', 'B+', 'Completed'),
    (3, 2008, '2024-08-12', NULL, 'Enrolled'),
    (4, 1002, '2022-09-10', 'A', 'Completed'),
    (4, 2010, '2023-09-05', 'B', 'Completed'),
    (5, 1005, '2024-01-18', NULL, 'Withdrawn'),
    (8, 2004, '2024-08-11', NULL, 'Enrolled');

-- 7. BookLoan
INSERT INTO Book_Loan
(Book_Title, Category, Student_ID, Issue_Date, Due_Date, Return_Date, Fine_Amount)
VALUES
    ('Database System Concepts', 'Database', 1, '2025-01-05', '2025-01-20', '2025-01-18', 0.00),
    ('Clean Code', 'Programming', 2, '2025-01-10', '2025-01-25', '2025-01-30', 50.00),
    ('Operating System Concepts', 'Systems', 1, '2025-02-01', '2025-02-15', NULL, 0.00),
    ('Principles of Marketing', 'Management', 4, '2025-01-12', '2025-01-27', '2025-01-26', 0.00),
    ('Computer Networking', 'Networking', 3, '2025-01-15', '2025-01-30', '2025-02-05', 60.00),
    ('SQL Performance Explained', 'Database', 8, '2025-02-03', '2025-02-18', NULL, 0.00),
    ('Financial Management', 'Management', 7, '2025-01-08', '2025-01-23', '2025-01-29', 60.00),
    ('Data Structures in C', 'Programming', 5, '2025-02-05', '2025-02-20', NULL, 0.00);

-- 8. Guardian
INSERT INTO Guardian
(Guardian_Name, Guardian_Relation, Emergency_Contact, Student_ID)
VALUES
    ('Hari Lal','Father','9876543210',1),
    ('Sita Shah','Grandmother','9801234567',6);

-- Select
SELECT * FROM Enrollment;
SELECT * FROM Book_Loan;
SELECT * FROM Guardian;

-- 7. Book_
ALTER TABLE Book_Loan
RENAME TO Book_Credit;

-- 1. Department
ALTER TABLE Department
MODIFY Department_ID INT NOT NULL,
MODIFY Department_Name VARCHAR(100) NOT NULL,
MODIFY Faculty_Name VARCHAR(100) NOT NULL,
MODIFY Office_Location VARCHAR(100) NULL;

ALTER TABLE Department
ADD CONSTRAINT UQ_Department_Name
UNIQUE (Department_Name);

ALTER TABLE Department
ADD CONSTRAINT CHK_Department_ID
CHECK (Department_ID > 0);

-- 2. Student
ALTER TABLE Student
-- MODIFY Student_ID INT NOT NULL AUTO_INCREMENT,
MODIFY First_Name VARCHAR(60) NOT NULL,
MODIFY Last_Name VARCHAR(60) NOT NULL,
MODIFY Date_Of_Birth DATE NULL,
MODIFY Email VARCHAR(150) NOT NULL,
MODIFY Phone VARCHAR(20) NULL,
MODIFY Admission_Date DATE NOT NULL DEFAULT (CURRENT_DATE);

ALTER TABLE Student
ADD CONSTRAINT UQ_Student_Email
UNIQUE (Email);

ALTER TABLE Student
ADD CONSTRAINT CHK_Student_Email
CHECK (Email LIKE '%@%.%');

-- 3. Program
ALTER TABLE Program
MODIFY Program_ID INT NOT NULL AUTO_INCREMENT,
MODIFY Program_Name VARCHAR(120) NOT NULL,
MODIFY Degree_Level VARCHAR(30) NOT NULL,
MODIFY Duration_Years TINYINT NOT NULL;

ALTER TABLE Program
ADD CONSTRAINT UQ_Program_Program_Name
UNIQUE (Program_Name);

ALTER TABLE Program
ADD CONSTRAINT CHK_Program_Duration
CHECK (Duration_Years BETWEEN 1 AND 8);

-- 4. Instuctor
ALTER TABLE Instructor
MODIFY Instructor_ID INT NOT NULL AUTO_INCREMENT,
MODIFY First_Name VARCHAR(60) NOT NULL,
MODIFY Last_Name VARCHAR(60) NOT NULL,
MODIFY Email VARCHAR(150) NOT NULL,
MODIFY Hire_Date DATE NOT NULL,
MODIFY Designation VARCHAR(60) NULL,
MODIFY Salary DECIMAL(10,2) NOT NULL;

ALTER TABLE Instructor
ADD CONSTRAINT UQ_Instructor_Email
UNIQUE (Email);

ALTER TABLE Instructor
ADD CONSTRAINT CHK_Instructor_Salary
CHECK (Salary > 0);

-- 5. Subject
ALTER TABLE Subject
-- MODIFY Subject_ID INT NOT NULL AUTO_INCREMENT,
MODIFY Code VARCHAR(20) NOT NULL,
MODIFY Name VARCHAR(120) NOT NULL,
MODIFY Credit_Hours TINYINT NOT NULL,
MODIFY Semester_Number TINYINT NOT NULL;

ALTER TABLE Subject
ADD CONSTRAINT UQ_Subject_Code
UNIQUE (Code);

ALTER TABLE Subject
ADD CONSTRAINT UQ_Subject_Name
UNIQUE (Name);

ALTER TABLE Subject
ADD CONSTRAINT CHK_Subject_Semester
CHECK (Semester_Number BETWEEN 1 AND 8);

ALTER TABLE Subject
ADD CONSTRAINT CHK_Subject_Credit
CHECK (Credit_Hours BETWEEN 1 AND 6);


-- Select All
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Program;
SELECT * FROM Instructor;
SELECT * FROM Subject;
SELECT * FROM Enrollment;
SELECT * FROM Book_Credit;




-- DISTINCT
-- CONCAT(__,"",__)
-- AS

-- SELECT