-- 1. Create a table named Employees having(Id,Fname,Lname,Age,Salary) columns.to
-- • Insert 5 records in a table.
-- • Apply NOT NULL constraint on all columns.
-- • Apply Primrary Key constraint on Id column.
-- • Update Salary of employee from 15000 to 30000 whose age is greater than 30.
-- • Delete employee details having age less than 18.

-- CREATE TABLE Employees (
--     Id INT NOT NULL PRIMARY KEY,
--     Fname VARCHAR(100) NOT NULL,
--     Lname VARCHAR(100) NOT NULL,
--     Age INT NOT NULL,
--     Salary DECIMAL(10, 2) NOT NULL
-- );

-- INSERT INTO Employees (Id, Fname, Lname, Age, Salary) VALUES
-- (1, 'John', 'Doe', 25, 20000.00),
-- (2, 'Jane', 'Smith', 32, 25000.00),
-- (3, 'Michael', 'Johnson', 28, 22000.00),
-- (4, 'Emily', 'Davis', 35, 30000.00),
-- (5, 'David', 'Wilson', 40, 35000.00);

-- UPDATE Employees
-- SET Salary = 30000.00
-- WHERE Salary = 15000.00 AND Age > 30;

-- DELETE FROM Employees
-- WHERE Age < 18;

-- SELECT * FROM Employees;

-- 2. Create a table named Students having (Id,Sname,Sage,Scourse) columns.
-- • Insert 5 records in a table.
-- • Apply NOT NULL constraint on all columns.
-- • Apply check constraint on Age column whose age is less than 5 years.
-- • Update Student course name from ‘BCA’ to ‘iMCA’ whose Sname is ‘Rahul’.
-- • Delete student details whose course name is ‘BCA’.

-- CREATE TABLE Students (
--     Id INT NOT NULL,
--     Sname VARCHAR(50) NOT NULL,
--     Sage INT NOT NULL CHECK (Sage < 5),
--     Scourse VARCHAR(50) NOT NULL,
--     PRIMARY KEY (Id)
-- );

-- INSERT INTO Students VALUES
-- (1, 'Rahul', 3, 'BCA'),
-- (2, 'Amit', 4, 'BCA'),
-- (3, 'Priya', 2, 'MCA'),
-- (4, 'Neha', 1, 'BCA'),
-- (5, 'Karan', 4, 'iMCA');

-- UPDATE Students
-- SET Scourse = "iMCA"
-- WHERE Scourse = "BCA" AND Sname = "Rahul";

-- DELETE FROM Students
-- WHERE Scourse = "BCA";

-- SELECT * FROM Students;

-- 3. Create a table named Motorcycles having(MId,Mname,Mtype) columns.
-- • Insert 5 records in a table.
-- • Apply NOT NULL constraint on all columns.
-- • Apply DEFAULT constraint on Mtype column whose default vaule will be ‘two wheeler’.
-- • Update Mtype value from 2 wheeler to 4 wheeler whose Mname will be ‘Cars’.
-- • Delete Motorcycles details having Mtype ‘three wheeler’.

-- CREATE TABLE Motorcycles (
--     MId INT NOT NULL PRIMARY KEY,
--     Mname VARCHAR(50) NOT NULL,
--     Mtype VARCHAR(50) NOT NULL DEFAULT 'two wheeler'
-- );

-- INSERT INTO Motorcycles VALUES
-- (1, 'Honda', 'two wheeler'),
-- (2, 'Hyundai', 'four wheeler'),
-- (3, 'Bajaj', 'two wheeler'),
-- (4, 'Auto', 'three wheeler'),
-- (5, 'Tata', 'four wheeler');

-- UPDATE Motorcycles
-- SET Mtype = '4 wheeler'
-- WHERE Mtype = '2 wheeler' AND Mname = 'Cars';

-- DELETE FROM Motorcycles
-- WHERE Mtype = 'three wheeler';

-- SELECT * FROM Motorcycles;

-- 4. Create a table named Subjects having(SId, SubName, CollageName) columns.
-- • Insert 5 records in a table.
-- • Apply NOT NULL constraint on all columns.
-- • Apply UNIQUE constraint on SubName.
-- • Update SubName from ‘DBMS’ to ‘SQL’ having CollegeName ‘FCAIT’.
-- • Apply Default constraint on CollageName column whose default value will be ‘FCAIT’.

-- CREATE TABLE Subjects (
--     SId INT NOT NULL PRIMARY KEY,
--     SubName VARCHAR(50) NOT NULL UNIQUE,
--     CollegeName VARCHAR(100) NOT NULL DEFAULT 'FCAIT'
-- );

-- INSERT INTO Subjects VALUES
-- (1, 'DBMS', 'FCAIT'),
-- (2, 'Python', 'GLS UNIVERSITY'),
-- (3, 'Java', 'FCAIT'),
-- (4, 'Networking', 'GLS UNIVERSITY'),
-- (5, 'Cyber Security', 'FCAIT');

-- UPDATE Subjects
-- SET SubName = 'SQL'
-- WHERE SubName = 'DBMS' AND CollegeName = 'FCAIT';

-- SELECT * FROM Subjects;

-- 5. Create a table named Course having(CId, CourseName, Sid,UName) columns.
-- • Insert 5 records in a table.
-- • Apply Foreign Key constraint on Sid which has to be referenced from Subjects.
-- • Apply UNIQUE constraint on CourseName.
-- • Update CourseName from ‘MCA’ to ‘IMCA’ whose Uname is ‘GLS UNIVERSITY’.
-- • Delete Course details who UName is ‘XYZ UNIVERSITY’.

CREATE TABLE Course (
    CId INT NOT NULL PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL UNIQUE,
    Sid INT NOT NULL,
    UName VARCHAR(100) NOT NULL,
    FOREIGN KEY (Sid) REFERENCES Subjects(SId)
);

INSERT INTO Course VALUES
(1, 'MCA', 1, 'GLS UNIVERSITY'),
(2, 'BCA', 2, 'XYZ UNIVERSITY'),
(3, 'BBA', 3, 'GLS UNIVERSITY'),
(4, 'MBA', 4, 'XYZ UNIVERSITY'),
(5, 'BSc IT', 5, 'GLS UNIVERSITY');

UPDATE Course
SET CourseName = 'IMCA'
WHERE CourseName = 'MCA' AND UName = 'GLS UNIVERSITY';

DELETE FROM Course
WHERE UName = 'XYZ UNIVERSITY';

SELECT * FROM Course;