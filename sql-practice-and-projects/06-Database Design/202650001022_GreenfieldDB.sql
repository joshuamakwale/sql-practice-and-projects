-- =====================================================================
-- CSE123: Fundamentals of Database Management Systems
-- Practical Database Project: A Database for Student Registration
--                             at Greenfield University
-- Student : Joshua Makwale          Student ID: 202650001022
-- Lecturer: Mr. Branson Bazungu     University of Edenberg

-- =====================================================================

DROP DATABASE IF EXISTS greenfield_db;
CREATE DATABASE greenfield_db;
USE greenfield_db;

-- =====================================================================
-- SECTION 6.1  CREATE TABLES  (parent tables first, child tables last)
-- =====================================================================

CREATE TABLE Department (
    DepartmentID    INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName  VARCHAR(80) NOT NULL UNIQUE,
    OfficeLocation  VARCHAR(50)
);

CREATE TABLE Lecturer (
    LecturerID      INT AUTO_INCREMENT PRIMARY KEY,
    FirstName       VARCHAR(50)  NOT NULL,
    LastName        VARCHAR(50)  NOT NULL,
    Email           VARCHAR(100) NOT NULL UNIQUE,
    Phone           VARCHAR(12),
    DepartmentID    INT NOT NULL,
    CONSTRAINT fk_lecturer_department
        FOREIGN KEY (DepartmentID) REFERENCES Department (DepartmentID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Student (
    StudentID       INT AUTO_INCREMENT PRIMARY KEY,
    FirstName       VARCHAR(50)  NOT NULL,
    LastName        VARCHAR(50)  NOT NULL,
    DateOfBirth     DATE,
    Email           VARCHAR(100) NOT NULL UNIQUE,
    Phone           VARCHAR(12),
    YearOfStudy     TINYINT      NOT NULL,
    DepartmentID    INT NOT NULL,
    CONSTRAINT chk_student_year CHECK (YearOfStudy BETWEEN 1 AND 5),
    CONSTRAINT fk_student_department
        FOREIGN KEY (DepartmentID) REFERENCES Department (DepartmentID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Course (
    CourseID        INT AUTO_INCREMENT PRIMARY KEY,
    CourseCode      VARCHAR(10)  NOT NULL UNIQUE,
    CourseName      VARCHAR(100) NOT NULL,
    CreditValue     TINYINT      NOT NULL,
    DepartmentID    INT NOT NULL,
    LecturerID      INT NOT NULL,
    CONSTRAINT chk_course_credit CHECK (CreditValue BETWEEN 1 AND 20),
    CONSTRAINT fk_course_department
        FOREIGN KEY (DepartmentID) REFERENCES Department (DepartmentID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_course_lecturer
        FOREIGN KEY (LecturerID) REFERENCES Lecturer (LecturerID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Enrolment (
    EnrolmentID     INT AUTO_INCREMENT PRIMARY KEY,
    StudentID       INT          NOT NULL,
    CourseID        INT          NOT NULL,
    Semester        TINYINT      NOT NULL,
    AcademicYear    CHAR(9)      NOT NULL,
    EnrolmentDate   DATE         NOT NULL,
    Mark            DECIMAL(5,2),
    CONSTRAINT chk_enrolment_semester CHECK (Semester IN (1, 2)),
    CONSTRAINT chk_enrolment_mark     CHECK (Mark BETWEEN 0 AND 100),
    CONSTRAINT uq_enrolment_once
        UNIQUE (StudentID, CourseID, AcademicYear, Semester),
    CONSTRAINT fk_enrolment_student
        FOREIGN KEY (StudentID) REFERENCES Student (StudentID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_enrolment_course
        FOREIGN KEY (CourseID) REFERENCES Course (CourseID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

SHOW TABLES;

-- =====================================================================
-- SECTION 6.2  SAMPLE DATA  (at least 5 rows in every table)
-- =====================================================================

INSERT INTO Department (DepartmentID, DepartmentName, OfficeLocation) VALUES
(1, 'Computer Science',          'Science Block, Room 12'),
(2, 'Mathematics and Statistics','Science Block, Room 25'),
(3, 'Business Studies',          'Admin Block, Room 4'),
(4, 'Engineering',               'Technical Block, Room 7'),
(5, 'Communication Studies',     'Library Wing, Room 3');

INSERT INTO Lecturer (LecturerID, FirstName, LastName, Email, Phone, DepartmentID) VALUES
(1, 'Chanda',  'Mulenga', 'cmulenga@greenfield.ac.zm', '0977000101', 1),
(2, 'Mutale',  'Phiri',   'mphiri@greenfield.ac.zm',   '0977000102', 1),
(3, 'Natasha', 'Zulu',    'nzulu@greenfield.ac.zm',    '0977000103', 2),
(4, 'Kelvin',  'Tembo',   'ktembo@greenfield.ac.zm',   '0977000104', 3),
(5, 'Grace',   'Lungu',   'glungu@greenfield.ac.zm',   '0977000105', 4),
(6, 'Peter',   'Sakala',  'psakala@greenfield.ac.zm',  '0977000106', 5);

INSERT INTO Student (StudentID, FirstName, LastName, DateOfBirth, Email, Phone, YearOfStudy, DepartmentID) VALUES
(1, 'Chipo',    'Banda',   '2004-03-14', 'cbanda@student.greenfield.ac.zm',   '0971000001', 2, 1),
(2, 'Mwila',    'Chanda',  '2003-07-22', 'mchanda@student.greenfield.ac.zm',  '0971000002', 3, 1),
(3, 'Thandiwe', 'Mumba',   '2005-01-09', 'tmumba@student.greenfield.ac.zm',   '0971000003', 1, 2),
(4, 'Joseph',   'Kapaya',  '2002-11-30', 'jkapaya@student.greenfield.ac.zm',  '0971000004', 4, 4),
(5, 'Natalia',  'Sichone', '2003-05-18', 'nsichone@student.greenfield.ac.zm', '0971000005', 2, 3),
(6, 'Bwalya',   'Kunda',   '2005-09-03', 'bkunda@student.greenfield.ac.zm',   '0971000006', 1, 1),
(7, 'Esther',   'Daka',    '2003-12-25', 'edaka@student.greenfield.ac.zm',    '0971000007', 3, 5),
(8, 'Kondwani', 'Moyo',    '2005-04-12', 'kmoyo@student.greenfield.ac.zm',    '0971000008', 1, 2);

INSERT INTO Course (CourseID, CourseCode, CourseName, CreditValue, DepartmentID, LecturerID) VALUES
(1, 'CSE101', 'Introduction to Programming',                  4, 1, 1),
(2, 'CSE123', 'Fundamentals of Database Management Systems', 4, 1, 2),
(3, 'CSE201', 'Data Structures and Algorithms',               4, 1, 1),
(4, 'MAT101', 'Discrete Mathematics',                         3, 1, 3),
(5, 'MAT110', 'Statistics I',                                 3, 2, 3),
(6, 'BUS101', 'Principles of Management',                     3, 3, 4),
(7, 'ENG101', 'Engineering Drawing',                          3, 4, 5),
(8, 'COM101', 'Communication Skills',                         2, 5, 4);

INSERT INTO Enrolment (EnrolmentID, StudentID, CourseID, Semester, AcademicYear, EnrolmentDate, Mark) VALUES
( 1, 1, 1, 1, '2025/2026', '2025-09-08', 78.00),
( 2, 1, 2, 1, '2025/2026', '2025-09-08', 71.50),
( 3, 1, 4, 1, '2025/2026', '2025-09-09', 64.00),
( 4, 2, 1, 1, '2025/2026', '2025-09-08', 59.00),
( 5, 2, 3, 2, '2025/2026', '2026-02-02', 82.00),
( 6, 2, 2, 2, '2025/2026', '2026-02-03', 67.00),
( 7, 3, 5, 1, '2025/2026', '2025-09-10', 88.00),
( 8, 3, 4, 1, '2025/2026', '2025-09-10', 91.00),
( 9, 4, 1, 1, '2025/2026', '2025-09-09', 55.00),
(10, 4, 5, 2, '2025/2026', '2026-02-04', 62.00),
(11, 5, 6, 1, '2025/2026', '2025-09-11', 74.00),
(12, 5, 8, 1, '2025/2026', '2025-09-11', 69.00),
(13, 5, 5, 2, '2025/2026', '2026-02-04', 48.00),
(14, 6, 1, 1, '2026/2027', '2026-09-07', NULL),
(15, 6, 4, 1, '2026/2027', '2026-09-07', NULL),
(16, 7, 8, 1, '2025/2026', '2025-09-11', 80.00),
(17, 7, 6, 2, '2025/2026', '2026-02-05', 76.00),
(18, 1, 3, 1, '2026/2027', '2026-09-07', NULL),
(19, 2, 5, 1, '2026/2027', '2026-09-07', NULL),
(20, 3, 1, 2, '2025/2026', '2026-02-02', 66.00),
(21, 6, 2, 1, '2026/2027', '2026-09-08', NULL);

SELECT * FROM Department;
SELECT * FROM Lecturer;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrolment;

-- =====================================================================
-- SECTION 6.3  THE 7 REQUIRED QUERY TYPES
-- =====================================================================

-- ---------------------------------------------------------------------
-- QUERY 1: Create and change a table (CREATE TABLE, ALTER TABLE)
-- Question: Make a backup copy of the Course table, then add a Notes
--           column to the copy.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS Course_Backup;
CREATE TABLE Course_Backup LIKE Course;
ALTER TABLE Course_Backup ADD COLUMN Notes VARCHAR(100);
DESCRIBE Course_Backup;
DROP TABLE Course_Backup;   -- tidy up so only the 5 design tables remain

-- ---------------------------------------------------------------------
-- QUERY 2: Add, change and remove data (INSERT, UPDATE, DELETE)
-- Question: Register a new student, correct one mark, then remove the
--           new student again.
-- ---------------------------------------------------------------------
INSERT INTO Student (StudentID, FirstName, LastName, DateOfBirth, Email, Phone, YearOfStudy, DepartmentID)
VALUES (9, 'Lubona', 'Siame', '2005-02-17', 'lsiame@student.greenfield.ac.zm', '0971000009', 1, 1);
SELECT StudentID, FirstName, LastName, DepartmentID FROM Student WHERE StudentID = 9;

UPDATE Enrolment SET Mark = 61.00 WHERE EnrolmentID = 4;
SELECT EnrolmentID, StudentID, CourseID, Mark FROM Enrolment WHERE EnrolmentID = 4;

DELETE FROM Student WHERE StudentID = 9;
SELECT COUNT(*) AS StudentsAfterDelete FROM Student;

-- ---------------------------------------------------------------------
-- QUERY 3: Simple search (SELECT ... WHERE ... ORDER BY)
-- Question: Which students are in Year 1 or Year 2, in alphabetical
--           order of surname?
-- ---------------------------------------------------------------------
SELECT StudentID, FirstName, LastName, YearOfStudy, DepartmentID
FROM Student
WHERE YearOfStudy <= 2
ORDER BY LastName ASC;

-- ---------------------------------------------------------------------
-- QUERY 4: Totals and counts (COUNT, SUM, AVG with GROUP BY)
-- Question: For each department, how many courses does it offer and
--           what are the total and average credit values?
-- ---------------------------------------------------------------------
SELECT DepartmentID,
       COUNT(*)          AS NumberOfCourses,
       SUM(CreditValue)  AS TotalCredits,
       AVG(CreditValue)  AS AverageCredits
FROM Course
GROUP BY DepartmentID
ORDER BY DepartmentID;

-- ---------------------------------------------------------------------
-- QUERY 5a: Joining tables (INNER JOIN)
-- Question: Show each 2025/2026 Semester 1 enrolment with the student's
--           name and the course name.
-- ---------------------------------------------------------------------
SELECT e.EnrolmentID,
       CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
       c.CourseCode,
       c.CourseName,
       e.Mark
FROM Enrolment e
INNER JOIN Student s ON e.StudentID = s.StudentID
INNER JOIN Course  c ON e.CourseID  = c.CourseID
WHERE e.AcademicYear = '2025/2026' AND e.Semester = 1
ORDER BY e.EnrolmentID;

-- ---------------------------------------------------------------------
-- QUERY 5b: Joining tables (LEFT JOIN)
-- Question: List every lecturer and the courses they teach, including
--           lecturers who do not teach any course yet.
-- ---------------------------------------------------------------------
SELECT l.LecturerID,
       CONCAT(l.FirstName, ' ', l.LastName) AS LecturerName,
       c.CourseCode,
       c.CourseName
FROM Lecturer l
LEFT JOIN Course c ON c.LecturerID = l.LecturerID
ORDER BY l.LecturerID, c.CourseCode;

-- ---------------------------------------------------------------------
-- QUERY 6: Query inside a query (subquery)
-- Question: Which results are above the average of all marks?
-- ---------------------------------------------------------------------
SELECT EnrolmentID, StudentID, CourseID, Mark
FROM Enrolment
WHERE Mark > (SELECT AVG(Mark) FROM Enrolment)
ORDER BY Mark DESC;

-- ---------------------------------------------------------------------
-- QUERY 7: Saved query (CREATE VIEW)
-- Question: Create a view that shows each result with the student, the
--           course and a letter grade worked out from the mark.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_StudentResults AS
SELECT e.EnrolmentID,
       CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
       c.CourseCode,
       e.AcademicYear,
       e.Semester,
       e.Mark,
       CASE
           WHEN e.Mark IS NULL THEN 'Pending'
           WHEN e.Mark >= 80   THEN 'A'
           WHEN e.Mark >= 70   THEN 'B'
           WHEN e.Mark >= 60   THEN 'C'
           WHEN e.Mark >= 50   THEN 'D'
           ELSE 'F'
       END AS Grade
FROM Enrolment e
INNER JOIN Student s ON e.StudentID = s.StudentID
INNER JOIN Course  c ON e.CourseID  = c.CourseID;

SELECT * FROM vw_StudentResults
WHERE AcademicYear = '2025/2026'
ORDER BY Mark DESC;

-- =====================================================================
-- OPTIONAL QUERIES (extra credit): index, stored procedure, transaction
-- =====================================================================

-- Optional A: Index
-- Question: Speed up searches for students by surname.
CREATE INDEX idx_student_lastname ON Student (LastName);
SHOW INDEX FROM Student;

-- Optional B: Stored procedure
-- Question: Print the class list of any course when given its code.
DROP PROCEDURE IF EXISTS sp_ClassList;
DELIMITER $$
CREATE PROCEDURE sp_ClassList (IN p_CourseCode VARCHAR(10))
BEGIN
    SELECT c.CourseCode,
           CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
           e.AcademicYear,
           e.Semester
    FROM Enrolment e
    INNER JOIN Student s ON e.StudentID = s.StudentID
    INNER JOIN Course  c ON e.CourseID  = c.CourseID
    WHERE c.CourseCode = p_CourseCode
    ORDER BY s.LastName;
END$$
DELIMITER ;
CALL sp_ClassList('CSE101');

-- Optional C: Transaction (ROLLBACK)
-- Question: Show that a wrong update can be undone.
START TRANSACTION;
UPDATE Enrolment SET Mark = 0 WHERE CourseID = 1;
SELECT EnrolmentID, CourseID, Mark FROM Enrolment WHERE CourseID = 1;   -- marks are 0 for now
ROLLBACK;
SELECT EnrolmentID, CourseID, Mark FROM Enrolment WHERE CourseID = 1;   -- original marks are back
