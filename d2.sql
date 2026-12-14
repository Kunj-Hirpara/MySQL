-- 1. Create a table named Employees having(Id,Fname,Lname,Age,Salary) columns.to
-- • Insert 5 records in a table.
-- • Apply NOT NULL constraint on all columns.
-- • Apply Primrary Key constraint on Id column.
-- • Update Salary of employee from 15000 to 30000 whose age is greater than 30.
-- • Delete employee details having age less than 18.


-- 2. Create a table named Students having (Id,Sname,Sage,Scourse) columns.
-- • Insert 5 records in a table.
-- • Apply NOT NULL constraint on all columns.
-- • Apply check constraint on Age column whose age is less than 5 years.
-- • Update Student course name from ‘BCA’ to ‘iMCA’ whose Sname is ‘Rahul’.
-- • Delete student details whose course name is ‘BCA’.


-- 3. Create a table named Motorcycles having(MId,Mname,Mtype) columns.
-- • Insert 5 records in a table.
-- • Apply NOT NULL constraint on all columns.
-- • Apply DEFAULT constraint on Mtype column whose default vaule will be ‘two wheeler’.
-- • Update Mtype value from 2 wheeler to 4 wheeler whose Mname will be ‘Cars’.
-- • Delete Motorcycles details having Mtype ‘three wheeler’.


-- 4. Create a table named Subjects having(SId, SubName, CollageName) columns.
-- • Insert 5 records in a table.
-- • Apply NOT NULL constraint on all columns.
-- • Apply UNIQUE constraint on SubName.
-- • Update SubName from ‘DBMS’ to ‘SQL’ having CollegeName ‘FCAIT’.
-- • Apply Default constraint on CollageName column whose default value will be ‘FCAIT’.


-- 5. Create a table named Course having(CId, CourseName, Sid,UName) columns.
-- • Insert 5 records in a table.
-- • Apply Foreign Key constraint on Sid which has to be referenced from Subjects.
-- • Apply UNIQUE constraint on CourseName.
-- • Update CourseName from ‘MCA’ to ‘IMCA’ whose Uname is ‘GLS UNIVERSITY’.
-- • Delete Course details who UName is ‘XYZ UNIVERSITY’.