-- 1. Create a table named Students having(StudentID, FirstName, LastName, Age, Grade, GPA) columns.
-- • Insert at least 5 records into the Students table with different values for each column.
-- • Retrieve all students who are 18 years old or older.
-- • Retrieve students whose last name is 'Smith'.
-- • Retrieve students who have a GPA greater than or equal to 3.5.
-- • Update the grade of the student with StudentID 3 to 'B'.
-- • Delete all records of students who are younger than 20.

-- CREATE TABLE Student1 (
--     StudentId INT NOT NULL PRIMARY KEY,
--     FirstName VARCHAR(50) NOT NULL,
--     LastName VARCHAR(50) NOT NULL,
--     Age INT NOT NULL,
--     Grade CHAR(1) NOT NULL,
--     GPA DECIMAL(3, 2) NOT NULL
-- );

-- INSERT INTO Student1 VALUES
-- (1, 'John', 'Doe', 19, 'A', 3.8),
-- (2, 'Jane', 'Smith', 20, 'B', 3.2),
-- (3, 'Michael', 'Johnson', 18, 'C', 2.9),
-- (4, 'Emily', 'Davis', 21, 'A', 3.9),
-- (5, 'William', 'Brown', 22, 'B', 3.5);

-- SELECT * FROM Student1
-- WHERE Age >= 18;

-- SELECT * FROM Student1
-- WHERE LastName = "Smith";

-- SELECT * FROM Student1
-- WHERE GPA >= 3.5;

-- UPDATE Student1
-- SET Grade = "B"
-- WHERE StudentId = 3;

-- DELETE FROM Student1
-- WHERE Age < 20;

-- SELECT * FROM Student1;

-- 2. Create a table named Students having(STUDENTID, FirstName, LastName, MathScore1, 
-- MathScore2) columns.
-- • Insert at least 5 records into the MathScores table with different values for each column.
-- • Calculate the total math score (MathTotal) for each student by adding MathScore1 and 
-- MathScore2.
-- • Calculate the average math score (MathAverage) for each student using the formula: 
-- MathAverage = (MathScore1 + MathScore2) / 2.
-- • Update the MathScore2 for the student with StudentID 3 to double its current value.
-- • Calculate the difference (MathScoreDifference) between MathScore1 and MathScore2 for 
-- each student.
-- • Delete all records of students who have a total math score (MathTotal) less than 120.

-- CREATE TABLE MathScores (
--     StudentId INT NOT NULL PRIMARY KEY,
--     FirstName VARCHAR(50) NOT NULL,
--     LastName VARCHAR(50) NOT NULL,
--     MathScore1 INT NOT NULL,
--     MathScore2 INT NOT NULL
-- );

-- INSERT INTO MathScores VALUES
-- (1, 'John', 'Doe', 60, 70),
-- (2, 'Jane', 'Smith', 80, 90),
-- (3, 'Michael', 'Johnson', 50, 60),
-- (4, 'Emily', 'Davis', 90, 95),
-- (5, 'William', 'Brown', 70, 75);

-- ALTER TABLE MathScores
-- ADD MathTotal INT DEFAULT 0;

-- UPDATE MathScores
-- SET MathTotal = MathScore1 + MathScore2;

-- ALTER TABLE MathScores
-- ADD MathAverage DECIMAL(5, 2) DEFAULT 0;

-- UPDATE MathScores
-- SET MathAverage = (MathScore1 + MathScore2) / 2;

-- UPDATE MathScores
-- SET MathScore2 = MathScore2 * 2
-- WHERE StudentId = 3;

-- ALTER TABLE MathScores
-- ADD MathScoreDifference INT DEFAULT 0;

-- UPDATE MathScores
-- SET MathScoreDifference = MathScore1 - MathScore2;

-- SELECT * FROM MathScores;

-- DELETE FROM MathScores
-- WHERE MathTotal < 120;

-- SELECT * FROM MathScores;

-- 3. Create a table named EmployeeData having(EmployeeID,FirstName,LastName,Department,Salary, 
-- YearsOfService) columns.
-- • Insert at least 5 records into the EmployeeData table with different values for each column.
-- • Retrieve all employees who work in the 'Finance' department and have a salary greater than 
-- 50,000.
-- • Retrieve employees who work in either the 'Human Resources' department or the 'IT' 
-- department.
-- • Retrieve employees who have either a salary less than $40,000 or more than 10 years of service.
-- • Update the department for the employee with EmployeeID 3 to 'Marketing' if their salary is 
-- greater than $60,000.
-- • Delete all records of employees who work in the 'Sales' department and have less than 5 years of
-- service.

-- CREATE TABLE EmployeeData (
--     EmployeeId INT NOT NULL PRIMARY KEY,
--     FirstName VARCHAR(50) NOT NULL,
--     LastName VARCHAR(50) NOT NULL,
--     Department VARCHAR(50) NOT NULL,
--     Salary DECIMAL(10, 2) NOT NULL,
--     YearsOfService INT NOT NULL
-- );

-- INSERT INTO EmployeeData VALUES
-- (1, 'John', 'Doe', 'Finance', 60000.00, 8),
-- (2, 'Jane', 'Smith', 'Human Resources', 45000.00, 5),
-- (3, 'Michael', 'Johnson', 'IT', 70000.00, 12),
-- (4, 'Emily', 'Davis', 'Sales', 35000.00, 3),
-- (5, 'William', 'Brown', 'Finance', 55000.00, 15);

-- SELECT * FROM EmployeeData
-- WHERE Department = 'Finance' AND Salary > 50000;

-- SELECT * FROM EmployeeData
-- WHERE Department = 'Human Resources' OR Department = 'IT';
-- -- WHERE Department IN ('Human Resources', 'IT');

-- SELECT * FROM EmployeeData
-- WHERE Salary < 40000 OR YearsOfService > 10;

-- UPDATE EmployeeData
-- SET Department = 'Marketing'
-- WHERE EmployeeId = 3 AND Salary > 60000;

-- DELETE FROM EmployeeData
-- WHERE Department = 'Sales' AND YearsOfService < 5;

-- SELECT * FROM EmployeeData;

-- 4. Create table named Product Inventory having (ProductID, ProductName, Category, Price, StockQuantity, 
-- Manufacturer) columns
-- • Insert at least 5 records into the ProductInventory table with different values for each column.
-- • Retrieve products whose prices are between $20 and $50.
-- • Retrieve products that belong to the category 'Electronics' and have a stock quantity greater than 10.
-- • Retrieve products where the manufacturer is not specified (NULL).
-- • Retrieve products with names that start with the letter 'S'.
-- • Update the stock quantity for products with ProductID in (2, 4, 5) to 100.
-- • Delete all records of products whose category is either 'Clothing' or 'Toys'.

-- CREATE TABLE ProductInventory (
--     ProductId INT NOT NULL PRIMARY KEY,
--     ProductName VARCHAR(100) NOT NULL,
--     Category VARCHAR(50) NOT NULL,
--     Price DECIMAL(10, 2) NOT NULL,
--     StockQuantity INT NOT NULL,
--     Manufacturer VARCHAR(100)
-- );

-- INSERT INTO ProductInventory VALUES
-- (1, 'Smartphone', 'Electronics', 299.99, 50, 'TechCorp'),
-- (2, 'Laptop', 'Electronics', 799.99, 30, 'CompTech'),
-- (3, 'T-shirt', 'Clothing', 19.99, 100, NULL),
-- (4, 'Headphones', 'Electronics', 49.99, 20, 'SoundWave'),
-- (5, 'Action Figure', 'Toys', 14.99, 200, NULL);

-- SELECT * FROM ProductInventory
-- WHERE Price BETWEEN 20 AND 50;

-- SELECT * FROM ProductInventory
-- WHERE Category = 'Electronics' AND StockQuantity > 10;

-- SELECT * FROM ProductInventory
-- WHERE Manufacturer IS NULL;

-- SELECT * FROM ProductInventory
-- WHERE ProductName LIKE 'S%';

-- UPDATE ProductInventory
-- SET StockQuantity = 100
-- WHERE ProductId IN (2, 4, 5);

-- DELETE FROM ProductInventory
-- WHERE Category IN ('Clothing', 'Toys');

-- SELECT * FROM ProductInventory;

-- 5. Create a table named SalesData having (TransactionID, ProductID, Quantity, UnitPrice, Discount) columns.
-- • Insert at least 10 records into the SalesData table with different values for each column.
-- • Calculate the total sales amount for each transaction using the formula: TotalAmount = 
-- Quantity * (UnitPrice – Discount).
-- • Retrieve the product that has the highest total sales amount across all transactions.
-- • Calculate the average quantity sold per transaction.
-- • Retrieve the total number of transactions.
-- • Calculate the sum of all discounts applied in the sales data.
-- • Retrieve the products with more than 20 transactions.

-- CREATE TABLE SalesData (
--     TransactionId INT NOT NULL PRIMARY KEY,
--     ProductId INT NOT NULL,
--     Quantity INT NOT NULL,
--     UnitPrice DECIMAL(10, 2) NOT NULL,
--     Discount DECIMAL(10, 2) NOT NULL
-- );

-- INSERT INTO SalesData VALUES
-- (1, 1, 5, 20.00, 2.00),
-- (2, 2, 10, 15.00, 1.50),
-- (3, 3, 8, 30.00, 3.00),
-- (4, 4, 12, 25.00, 2.50),
-- (5, 5, 6, 18.00, 1.80),
-- (6, 1, 7, 20.00, 2.00),
-- (7, 2, 9, 15.00, 1.50),
-- (8, 3, 11, 30.00, 3.00),
-- (9, 4, 4, 25.00, 2.50),
-- (10, 5, 15, 18.00, 1.80);

-- ALTER TABLE SalesData
-- ADD TotalAmount DECIMAL(10, 2) DEFAULT 0;

-- UPDATE SalesData
-- SET TotalAmount = Quantity * (Unitprice - Discount);

-- SELECT MAX(TotalAmount) AS HighestTotalSales
-- FROM SalesData;

-- SELECT AVG(Quantity) AS AverageQuantitySold
-- FROM SalesData;

-- SELECT COUNT(*) AS TotalTransactions
-- FROM SalesData;

-- SELECT SUM(Discount) AS TotalDiscounts
-- FROM SalesData;

-- SELECT ProductId, COUNT(*) AS TransactionCount
-- FROM SalesData
-- GROUP BY ProductId
-- HAVING COUNT(*) > 20;

-- 6.  Create a table named Employees having(EmployeeID, FirstName, LastName, Salary, HireDate) 
-- columns and another table named Projects having(ProjectID, ProjectName, StartDate, EndDate, Status) 
-- columns.
-- • Insert at least 5 records into the Employees table and 3 records into the Projects table.
-- • Calculate a new column in the Employees table named AnnualSalary, which represents the 
-- annual salary for each employee. The formula is: AnnualSalary = Salary * 12.
-- • Create a view named ActiveProjects that includes projects with a 'Status' of 'In Progress' or 
-- 'Pending'. Use logical operators to filter the records.
-- • Calculate the total number of employees hired before the year 2020.
-- • Create a view named HighSalaryEmployees that includes employees with a salary greater than 
-- $60,000.
-- • Retrieve the projects that have not started yet (where StartDate is NULL).
-- • Calculate the average salary of employees who were hired in the year 2022.

-- CREATE TABLE Employee1 (
--     EmployeeId INT NOT NULL PRIMARY KEY,
--     FirstName VARCHAR(50) NOT NULL,
--     LastName VARCHAR(50) NOT NULL,
--     Salary DECIMAL(10, 2) NOT NULL,
--     HireDate DATE NOT NULL
-- );

-- INSERT INTO Employee1 VALUES
-- (1, 'John', 'Doe', 5000.00, '2019-05-15'),
-- (2, 'Jane', 'Smith', 7000.00, '2021-03-10'),
-- (3, 'Michael', 'Johnson', 6000.00, '2020-08-20'),
-- (4, 'Emily', 'Davis', 8000.00, '2022-01-05'),
-- (5, 'William', 'Brown', 5500.00, '2018-11-30');

-- CREATE TABLE Projects (
--     ProjectId INT NOT NULL PRIMARY KEY,
--     ProjectName VARCHAR(100) NOT NULL,
--     StartDate DATE,
--     EndDate DATE,
--     Status VARCHAR(50) NOT NULL
-- );

-- INSERT INTO Projects VALUES
-- (1, 'Project A', '2022-01-01', '2022-06-30', 'Completed'),
-- (2, 'Project B', NULL, NULL, 'Pending'),
-- (3, 'Project C', '2022-03-15', NULL, 'In Progress');

-- ALTER TABLE Employee1
-- ADD AnnualSalary DECIMAL(10, 2) DEFAULT 0;

-- UPDATE Employee1
-- SET AnnualSalary = Salary * 12;

-- CREATE VIEW ActiveProjects AS
-- SELECT * From Projects
-- WHERE Status IN ('In Progress', 'Pending');

-- SELECT * FROM ActiveProjects;

-- SELECT COUNT(*) AS EmployeesHiredBefore2020
-- FROM Employee1
-- WHERE HireDate < '2020-01-01';
-- -- WHERE YEAR(HireDate) < 2020;

-- CREATE VIEW HighSalaryEmployees AS
-- SELECT * FROM Employee1
-- WHERE Salary > 6000;

-- SELECT * FROM HighSalaryEmployees;

-- SELECT * FROM Projects
-- WHERE StartDate IS NULL;

-- SELECT AVG(Salary) AS AverageSalary2022
-- FROM Employee1
-- WHERE YEAR(HireDate) = 2022;

-- 7.  Create a table named ProducCatalog having(ProductID, ProductName, Category, UnitPrice, 
-- StockQuantity, LastUpdated) columns.
-- • Insert at least 8 records into the ProductCatalog table with different values for each column.
-- • Calculate a new column in the ProductCatalog table named InventoryValue, which represents 
-- the total value of the product in stock. The formula is: InventoryValue = UnitPrice * 
-- StockQuantity.
-- • Use a logical operator to retrieve products that belong to either the 'Electronics' category or have
-- a stock quantity greater than 50.
-- • Update the LastUpdated timestamp for the product with ProductID 3 to the current date and 
-- time.
-- • Retrieve products that have not been updated in the last 30 days.
-- • Calculate the average unit price for products in the 'Clothing' category.

-- CREATE TABLE ProductCatalog (
--     ProductId INT NOT NULL PRIMARY KEY,
--     ProductName VARCHAR(100) NOT NULL,
--     Category VARCHAR(50) NOT NULL,
--     UnitPrice DECIMAL(10, 2) NOT NULL,
--     StockQuantity INT NOT NULL,
--     LastUpdated DATETIME
-- );

-- INSERT INTO ProductCatalog VALUES
-- (1, 'Smartphone', 'Electronics', 299.99, 50, '2024-05-01 10:00:00'),
-- (2, 'Laptop', 'Electronics', 799.99, 30, '2024-05-02 11:00:00'),
-- (3, 'T-shirt', 'Clothing', 19.99, 100, '2024-04-15 09:30:00'),
-- (4, 'Headphones', 'Electronics', 49.99, 20, '2024-05-03 14:00:00'),
-- (5, 'Action Figure', 'Toys', 14.99, 200, '2024-04-20 08:45:00'),
-- (6, 'Jeans', 'Clothing', 39.99, 60, '2024-05-04 12:15:00'),
-- (7, 'Blender', 'Home Appliances', 59.99, 40, '2024-05-05 13:30:00'),
-- (8, 'Sneakers', 'Clothing', 89.99, 80, '2024-04-25 15:45:00');

-- ALTER TABLE ProductCatalog
-- ADD InventoryValue DECIMAL(10, 2) DEFAULT 0;

-- UPDATE ProductCatalog
-- SET InventoryValue = UnitPrice * StockQuantity;

-- SELECT * FROM ProductCatalog
-- WHERE Category = 'Electronics' OR StockQuantity > 50;

-- UPDATE ProductCatalog
-- SET LastUpdated = NOW()
-- WHERE ProductId = 3;

-- SELECT * FROM ProductCatalog
-- WHERE LastUpdated < NOW() - INTERVAL 30 DAY;

-- SELECT AVG(UnitPrice) AS AverageUnitPriceClothing
-- FROM ProductCatalog
-- WHERE Category = 'Clothing';

-- 8. Create a table named Authors having(AuthorID, AuthorName,BirthYear,Nationality) columns and 
-- another table named Books having(BookID, Title, PublicationYear, Genre, AuthorID) columns.
-- • Insert at least 6 records into the Authors table and 8 records into the Books table with different 
-- values for each column.
-- • Calculate a new column in the Books table named AgeOfAuthorAtPublication, which 
-- represents the age of the author when the book was published. The formula is: 
-- AgeOfAuthorAtPublication = PublicationYear – BirthYear.
-- • Use a logical operator to retrieve books in the 'Mystery' genre published after the year 2000.
-- • Update the Nationality of the author with AuthorID 3 to 'Canadian'.
-- • Create a view named YoungAuthors that includes authors who were born after the year 1980.
-- • Retrieve authors and their books where the author's nationality is 'Canadian' or the book genre is
-- 'Science Fiction'.
-- • Calculate the average age of authors at the time of publication for books in the 'Fantasy' genre.

-- CREATE TABLE Authors (
--     AuthorId INT NOT NULL PRIMARY KEY,
--     AuthorName VARCHAR(100) NOT NULL,
--     BirthYear INT NOT NULL,
--     Nationality VARCHAR(50) NOT NULL
-- );

-- INSERT INTO Authors VALUES
-- (1, 'Agatha Christie', 1890, 'British'),
-- (2, 'J.K. Rowling', 1965, 'British'),
-- (3, 'Stephen King', 1947, 'American'),
-- (4, 'George R.R. Martin', 1948, 'American'),
-- (5, 'Isaac Asimov', 1920, 'American'),
-- (6, 'Neil Gaiman', 1960, 'British');

-- CREATE TABLE Books (
--     BookId INT NOT NULL PRIMARY KEY,
--     Title VARCHAR(200) NOT NULL,
--     PublicationYear INT NOT NULL,
--     Genre VARCHAR(50) NOT NULL,
--     AuthorId INT NOT NULL,
--     FOREIGN KEY (AuthorId) REFERENCES Authors(AuthorId)
-- );

-- INSERT INTO Books VALUES
-- (1, 'Murder on the Orient Express', 1934, 'Mystery', 1),
-- (2, 'Harry Potter and the Sorcerer''s Stone', 1997, 'Fantasy', 2),
-- (3, 'The Shining', 1977, 'Horror', 3),
-- (4, 'A Game of Thrones', 1996, 'Fantasy', 4),
-- (5, 'Foundation', 1951, 'Science Fiction', 5),
-- (6, 'American Gods', 2001, 'Fantasy', 6),
-- (7, 'The Casual Vacancy', 2012, 'Drama', 2),
-- (8, 'Carrie', 1974, 'Horror', 3);

-- ALTER TABLE Books
-- ADD AgeOfAuthor INT;

-- UPDATE Books B
-- JOIN Authors A ON B.AuthorId = A.AuthorId
-- SET B.AgeOfAuthor = B.PublicationYear - A.BirthYear;

-- SELECT * FROM Books
-- WHERE Genre = 'Mystery' AND PublicationYear > 2000;

-- UPDATE Authors
-- SET Nationality = 'Canadian'
-- WHERE AuthorId = 3;

-- CREATE VIEW YoungAuthors AS
-- SELECT * FROM Authors
-- WHERE BirthYear > 1980;

-- SELECT * FROM YoungAuthors;

-- SELECT A.AuthorName, A.Nationality,
--        B.Title, B.Genre
-- FROM Authors A
-- JOIN Books B ON A.AuthorId = B.AuthorId
-- WHERE A.Nationality = 'Canadian'
-- OR B.Genre = 'Science Fiction';

-- SELECT AVG(AgeOfAuthor) AS AverageAge
-- FROM Books
-- WHERE Genre = 'Fantasy';

-- 9. Create a table named Students having(StudentID, FirstName, LastName, BirthYear, Major) columns 
-- and another table named Courses having(CourseID, CourseName, Department, Instructor, CreditHours) 
-- columns.
-- • Insert at least 7 records into the Students table and 5 records into the Courses table with 
-- different values for each column.
-- • Calculate a new column in the Students table named Age, which represents the current age of 
-- the student. The formula is: Age = YEAR(CURDATE()) - BirthYear.
-- • Use a logical operator to retrieve students who are majoring in 'Computer Science' and were 
-- born after the year 2000.
-- • Update the Instructor of the course with CourseID 3 to 'Dr. Johnson'.
-- • Create a new column in the Students table named CourseCount. Use a subquery to calculate the
-- number of courses each student is enrolled in.
-- • Retrieve courses offered by 'Dr. Johnson' in the 'Computer Science' department.
-- • Calculate the average number of credit hours for courses in the 'Mathematics' department.

-- CREATE TABLE Student2 (
--     StudentId INT NOT NULL PRIMARY KEY,
--     FirstName VARCHAR(50) NOT NULL,
--     LastName VARCHAR(50) NOT NULL,
--     BirthYear INT NOT NULL,
--     Major VARCHAR(50) NOT NULL
-- );

-- INSERT INTO Student2 VALUES
-- (1, 'John', 'Doe', 2001, 'Computer Science'),
-- (2, 'Jane', 'Smith', 1999, 'Mathematics'),
-- (3, 'Michael', 'Johnson', 2002, 'Physics'),
-- (4, 'Emily', 'Davis', 2000, 'Computer Science'),
-- (5, 'William', 'Brown', 1998, 'Chemistry'),
-- (6, 'Olivia', 'Wilson', 2003, 'Biology'),
-- (7, 'James', 'Taylor', 2001, 'Computer Science');

-- CREATE TABLE Coursess (
--     CourseId INT NOT NULL PRIMARY KEY,
--     CourseName VARCHAR(100) NOT NULL,
--     Department VARCHAR(50) NOT NULL,
--     Instructor VARCHAR(50) NOT NULL,
--     CreditHours INT NOT NULL
-- );

-- INSERT INTO Coursess VALUES
-- (1, 'Introduction to Programming', 'Computer Science', 'Dr. Smith', 3),
-- (2, 'Calculus I', 'Mathematics', 'Dr. Johnson', 4),
-- (3, 'Physics I', 'Physics', 'Dr. Brown', 4),
-- (4, 'Data Structures', 'Computer Science', 'Dr. Lee', 3),
-- (5, 'Organic Chemistry', 'Chemistry', 'Dr. Davis', 4);

-- ALTER TABLE Student2
-- ADD Age INT;

-- UPDATE Student2
-- SET Age = YEAR(CURDATE()) - BirthYear;

-- SELECT * FROM Student2
-- WHERE Major = 'Computer Science' AND BirthYear > 2000;

-- UPDATE Coursess
-- SET Instructor = 'Dr. Johnson'
-- WHERE CourseId = 3;

-- ALTER TABLE Student2
-- ADD CourseCount INT;

-- UPDATE Student2 S
-- SET CourseCount = (
--     SELECT COUNT(*) FROM Coursess C
--     WHERE C.Department = S.Major
-- );

-- SELECT * FROM Student2;

-- SELECT * FROM Coursess
-- WHERE Instructor = 'Dr. Johnson' AND Department = 'Computer Science';

-- SELECT AVG(CreditHours) AS AverageCreditHours
-- FROM Coursess
-- WHERE Department = 'Mathematics';

-- 10. Create a table named Employees having(EmployeeID, FirstName, LastName, Position, HireDate) 
-- columns , another table named Projects having(ProjectId, ProjectName, StartDate, EndDate, Status) 
-- another table named Assignments having(AssignmentID, EmployeeID, ProjectID, HoursWorked, 
-- AssignmentDate) columns.
-- • Insert at least 5 records into the Employees table, 4 records into the Projects table, and 10 
-- records into the Assignments table with different values for each column.
-- • Calculate a new column in the Assignments table named Cost, which represents the cost of 
-- each assignment. Assume an hourly rate of $25. The formula is: Cost = HoursWorked * 25.
-- • Update the Status of the project with ProjectID 2 to 'Completed'.
-- • Use a logical operator to retrieve employees who hold the position of 'Software Engineer' and 
-- were hired after the year 2019.
-- • Create a new column in the Assignments table named CompletionStatus. Use a CASE 
-- statement to set the value of CompletionStatus to 'On Track' if AssignmentDate is before the 
-- EndDate of the associated project, and 'Delayed' otherwise.
-- • Retrieve assignments where the completion status is 'Delayed'.
-- • Calculate the average hours worked per assignment.

CREATE TABLE Employee2 (
    EmployeeId INT NOT NULL PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Position VARCHAR(50) NOT NULL,
    HireDate DATE NOT NULL
);

INSERT INTO Employee2 VALUES
(1, 'John', 'Doe', 'Software Engineer', '2020-05-15'),
(2, 'Jane', 'Smith', 'Project Manager', '2018-03-10'),
(3, 'Michael', 'Johnson', 'Software Engineer', '2021-08-20'),
(4, 'Emily', 'Davis', 'Business Analyst', '2019-01-05'),
(5, 'William', 'Brown', 'Software Engineer', '2022-11-30');

CREATE TABLE Projects1 (
    ProjectId INT NOT NULL PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Status VARCHAR(50) NOT NULL
);

INSERT INTO Projects1 VALUES
(1, 'Project A', '2022-01-01', '2022-06-30', 'Completed'),
(2, 'Project B', '2022-02-15', '2022-08-15', 'In Progress'),
(3, 'Project C', '2022-03-15', '2022-09-15', 'Pending'),
(4, 'Project D', '2022-04-01', '2022-10-01', 'In Progress');

CREATE TABLE Assignments (
    AssignmentId INT NOT NULL PRIMARY KEY,
    EmployeeId INT NOT NULL,
    ProjectId INT NOT NULL,
    HoursWorked INT NOT NULL,
    AssignmentDate DATE NOT NULL,
    FOREIGN KEY (EmployeeId) REFERENCES Employee2(EmployeeId),
    FOREIGN KEY (ProjectId) REFERENCES Projects1(ProjectId)
);

INSERT INTO Assignments VALUES
(1, 1, 1, 40, '2022-01-10'),
(2, 2, 2, 35, '2022-02-20'),
(3, 3, 3, 45, '2022-03-25'),
(4, 4, 4, 30, '2022-04-05'),
(5, 5, 1, 50, '2022-05-15'),
(6, 1, 2, 25, '2022-06-10'),
(7, 2, 3, 20, '2022-07-20'),
(8, 3, 4, 55, '2022-08-25'),
(9, 4, 1, 60, '2022-09-05'),
(10, 5, 2, 70, '2022-10-15');

ALTER TABLE Assignments
ADD Cost DECIMAL(10, 2) DEFAULT 0;

UPDATE Assignments
SET Cost = HoursWorked * 25;

UPDATE Projects1
SET Status = 'Completed'
WHERE ProjectId = 2;

SELECT * FROM Employee2
WHERE Position = 'Software Engineer' AND HireDate > '2019-01-01';

ALTER TABLE Assignments
ADD CompletionStatus VARCHAR(20);

UPDATE Assignments A
JOIN Projects1 P 
ON A.ProjectId = P.ProjectId
SET A.CompletionStatus = CASE 
    WHEN A.AssignmentDate < P.EndDate THEN 'On Track'
    ELSE 'Delayed'
END;

SELECT * FROM Assignments
WHERE CompletionStatus = 'Delayed';

SELECT AVG(HoursWorked) AS AverageHoursWorked
FROM Assignments;