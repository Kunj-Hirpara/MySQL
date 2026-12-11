-- 1. Create table Student having (Id,Name,Email,Age,Mobileno) fields
-- • All columns must have a constraint not null.
-- • Apply necessary data types on columns.
-- • Insert 10 records.
-- • Display Name and Age of Employee.
-- • Id column must be primary key.
-- • Email must have a default constraint value ‘abc@gmail.com’.
-- • Apply check constraint on Age having age greater than 18.

-- CREATE TABLE Student (
--     Id INT NOT NULL PRIMARY KEY,
--     Name VARCHAR(100) NOT NULL,
--     Email VARCHAR(100) NOT NULL DEFAULT 'abc@gmail.com',
--     Age INT NOT NULL CHECK(Age > 18),
--     MobileNo VARCHAR(15) NOT NULL
-- );

-- INSERT INTO Student (Id, Name, Email, Age, MobileNo) VALUES
-- (1, 'abc', 'abc1@gmail.com', 19, '1234567891'),
-- (2, 'def', 'def@gmail.com', 20, '1234567892'),
-- (3, 'ghi', 'ghi@gmail.com', 25, '1234567893'),
-- (4, 'jkl', 'jkl@gmail.com', 22, '1234567894'),
-- (5, 'mno', 'mno@gmail.com', 30, '1234567895'),
-- (6, 'pqr', 'pqr@gmail.com', 45, '1234567896'),
-- (7, 'stu', 'stu@gmail.com', 33, '1234567897'),
-- (8, 'vwx', 'vwx@gmail.com', 23, '1234567898'),
-- (9, 'kbc', 'kbc@gmail.com', 20, '1234567899'),
-- (10, 'xyz', 'xyz@gmail.com', 21, '1234567890');

-- SELECT Name, Age FROM Student;


-- 2. Create table Employee (EmployeeID, EmployeeName, EmpSSN, EmpMobile) fiels
-- • All columns must have a constraint not null.
-- • Apply necessary data types on columns.
-- • Insert 10 records.
-- • Display EmployeeName.
-- • EmployeeID must be primary key.
-- • EmployeeName must have a default constraint value ‘ABC’.

-- CREATE TABLE Employee (
--     EmployeeID INT NOT NULL PRIMARY KEY,
--     EmployeeName Varchar(100) NOT NULL DEFAULT 'ABC',
--     EmpSSN VARCHAR(15) NOT NULL,
--     EmpMobile VARCHAR(15) NOT NULL
-- );

-- INSERT INTO Employee (EmployeeID, EmployeeName, EmpSSN, EmpMobile) VALUES
-- (1, 'abc', '123-45-6789', '1234567891'),
-- (2, 'def', '987-65-4321', '1234567892'),
-- (3, 'ghi', '111-22-3333', '1234567893'),
-- (4, 'jkl', '444-55-6666', '1234567894'),
-- (5, 'mno', '777-88-9999', '1234567895'),
-- (6, 'pqr', '000-11-2222', '1234567896'),
-- (7, 'stu', '333-44-5555', '1234567897'),
-- (8, 'vwx', '666-77-8888', '1234567898'),
-- (9, 'kbc', '999-00-1111', '1234567899'),
-- (10, 'xyz', '222-33-4444', '1234567890');

-- SELECT EmployeeName FROM Employee;

-- 3. Create table Department (DepartmentID,DepartmentName,EmpID) fields
-- • All columns must have a constraint not null.
-- • Apply necessary data types on columns.
-- • Insert 10 records.
-- • Display all columns.
-- • EmployeeID should be treated as foreign key.
-- • DepartmentName must have a default constraint value ‘IT’.

-- CREATE TABLE Department (
--     DepartmentID INT NOT NULL PRIMARY KEY,
--     DepartmentName VARCHAR(100) NOT NULL DEFAULT 'IT',
--     EmpID INT NOT NULL,
--     FOREIGN KEY (EmpID) REFERENCES Employee(EmployeeID)
-- );

-- INSERT INTO Department (DepartmentID, DepartmentName, EmpID) VALUES
-- (1, 'HR', 1),
-- (2, 'Finance', 2),
-- (3, 'Marketing', 3),
-- (4, 'Sales', 4),
-- (5, 'IT', 5),
-- (6, 'Operations', 6),
-- (7, 'Legal', 7),
-- (8, 'Research', 8),
-- (9, 'Development', 9),
-- (10, 'Support', 10);

-- SELECT * FROM Department;

-- 4. Create table Courses (CourseID, CourseName, SID) fields
-- • All columns must have a constraint not null except SID.
-- • Apply necessary data types on columns.
-- • Insert 15 records.
-- • Display all columns.
-- • SID should be treated as a foreign key take reference from Student table.
-- • CourseName must have a default constraint value ‘iMCA’.

CREATE TABLE Courses (
    CourseID INT NOT NULL PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL DEFAULT 'iMCA',
    SID INT,
    FOREIGN KEY (SID) REFERENCES Student(Id)
);

INSERT INTO Courses (CourseID, CourseName, SID) VALUES
(1, 'Mathematics', 1),
(2, 'Physics', 2),
(3, 'Chemistry', 3),
(4, 'Biology', 4),
(5, 'Computer Science', 5),
(6, 'English', 6),
(7, 'History', 7),
(8, 'Geography', 8),
(9, 'Economics', 9),
(10, 'Political Science', 10),
(11, 'Philosophy', NULL),
(12, 'Sociology', NULL),
(13, 'Psychology', NULL),
(14, 'Art', NULL),
(15, 'Music', NULL);

SELECT * FROM Courses;