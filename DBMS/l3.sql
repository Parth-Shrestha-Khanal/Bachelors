USE ACE081BCT051;

-- 1. No need to add anything to Department
-- 2. Add Program_ID to Student
ALTER TABLE Student
ADD Program_ID INT NOT NULL;

UPDATE Student SET Program_ID = 999 WHERE Student_ID = 1;
UPDATE Student SET Program_ID = 999 WHERE Student_ID = 2;
UPDATE Student SET Program_ID = 998 WHERE Student_ID = 3;
UPDATE Student SET Program_ID = 997 WHERE Student_ID = 4;
UPDATE Student SET Program_ID = 998 WHERE Student_ID = 5;
UPDATE Student SET Program_ID = 996 WHERE Student_ID = 6;
UPDATE Student SET Program_ID = 997 WHERE Student_ID = 7;
UPDATE Student SET Program_ID = 999 WHERE Student_ID = 8;

ALTER TABLE Student
ADD CONSTRAINT FK_Student_Program
FOREIGN KEY (Program_ID)
REFERENCES Program(Program_ID);

-- 3. Add Department_ID to Program
ALTER TABLE Program
ADD Department_ID INT NOT NULL;

UPDATE Program SET Department_ID = 101 WHERE Program_ID = 999;
UPDATE Program SET Department_ID = 205 WHERE Program_ID = 998;
UPDATE Program SET Department_ID = 102 WHERE Program_ID = 997;
UPDATE Program SET Department_ID = 101 WHERE Program_ID = 996;

ALTER TABLE Program
ADD CONSTRAINT FK_Program_Department
FOREIGN KEY (Department_ID)
REFERENCES Department(Department_ID);

-- 4. Add Department_ID to Instructor
ALTER TABLE Instructor
ADD Department_ID INT NOT NULL;

UPDATE Instructor SET Department_ID = 101 WHERE Instructor_ID = 1;
UPDATE Instructor SET Department_ID = 101 WHERE Instructor_ID = 2;
UPDATE Instructor SET Department_ID = 205 WHERE Instructor_ID = 3;
UPDATE Instructor SET Department_ID = 102 WHERE Instructor_ID = 4;
UPDATE Instructor SET Department_ID = 301 WHERE Instructor_ID = 5;
UPDATE Instructor SET Department_ID = 205 WHERE Instructor_ID = 6;

ALTER TABLE Instructor
ADD CONSTRAINT FK_Instructor_Department
FOREIGN KEY (Department_ID)
REFERENCES Department(Department_ID);

-- 5. Add Department_ID to Subject
ALTER TABLE Subject
ADD Department_ID INT NOT NULL;

UPDATE Subject SET Department_ID = 101 WHERE Subject_ID = 1001;
UPDATE Subject SET Department_ID = 101 WHERE Subject_ID = 2004;
UPDATE Subject SET Department_ID = 101 WHERE Subject_ID = 3001;
UPDATE Subject SET Department_ID = 205 WHERE Subject_ID = 1005;
UPDATE Subject SET Department_ID = 205 WHERE Subject_ID = 2008;
UPDATE Subject SET Department_ID = 102 WHERE Subject_ID = 1002;
UPDATE Subject SET Department_ID = 102 WHERE Subject_ID = 2010;

ALTER TABLE Subject
ADD CONSTRAINT FK_Subject_Department
FOREIGN KEY (Department_ID)
REFERENCES Department(Department_ID);

-- Select All
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Program;
SELECT * FROM Instructor;
SELECT * FROM Subject;
SELECT * FROM Enrollment;
SELECT * FROM Book_Credit;



-- Select all instructors whose salary > 65000.
-- Select all subjects whose department is 1 and Credit Hours is 4.
-- Select all programs which lie in department 1,2 or 4
-- Select instructor records who have been hired after Jan 1, 2019 and before Jan 1, 2022.
-- Select all students whose name starts with ‘S’.
-- Select all subjects which are of the computer department. I.e. start with CS.
-- Select all book titles that contain the string ‘system’.
-- Select all records with missing phone data. 
-- Select all records of books which have not been returned. 
-- Select records of instructors in decreasing order of salary.
-- Select the top 3 highest salaries. 
-- Select records of students starting with the letter A, admitted after 2023-01-01 and display it in decreasing order of Admission Date.


SELECT * FROM Instructor
WHERE Salary>65000;

SELECT * FROM Subject
WHERE Department_ID=101 AND Credit_Hours=4;

SELECT * FROM Program
WHERE Department_ID=101 OR Department_ID=205 OR Department_ID=301;

SELECT * FROM Instructor
WHERE Hire_Date BETWEEN '2018-03-10' AND '2020-07-15';

SELECT * FROM Student
WHERE First_Name LIKE 'S%' OR First_Name LIKE 's%';

SELECT * FROM Subject
WHERE Code LIKE 'CS%';

SELECT * FROM Book_Credit
WHERE Book_Title LIKE '%system%';

SELECT * FROM Student
WHERE Phone IS NULl;

SELECT * FROM Book_Credit
WHERE Return_Date IS NULL;

SELECT * FROM Instructor
ORDER BY Salary DESC;

SELECT * FROM Instructor
ORDER BY Salary DESC
LIMIT 3;

SELECT * FROM Student
WHERE First_Name LIKE 'A%' OR First_Name LIKE 'a%' 
AND Admission_Date>'2023-01-01'
ORDER BY Admission_Date DESC;









SELECT MAX(Salary) AS 'max lol'
FROM Instructor;
-- SELECT * FROM Instructor
-- WHERE Salary='max lol';

-- SELECT MAX(Salary) AS 'max lol',First_Name
-- FROM Instructor;

SELECT * FROM Instructor
WHERE Salary=(SELECT MAX(Salary) AS 'max lol' FROM Instructor);



SELECT AVG(Salary) AS 'avg lol'
FROM Instructor;


SELECT * FROM Instructor
ORDER BY Salary DESC
LIMIT 1;
-- highest salary

SELECT * FROM Instructor
ORDER BY Salary DESC
LIMIT 1, 1;
-- 2nd highest suruko le skip 2nd le how many to display

SELECT * FROM Instructor
ORDER BY Salary DESC
LIMIT 2, 2;
-- 3RD AND 4TH HIGHEST

-- SELECT * FROM Instructor
-- ORDER BY Salary DESC
-- LIMIT 4;


-- all salary > avg salary

SELECT * FROM Instructor
WHERE Salary>(SELECT AVG(Salary) FROM Instructor);



