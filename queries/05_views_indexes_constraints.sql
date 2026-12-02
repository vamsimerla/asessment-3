-- HCL SQL Assessment 3
-- Part D: Views, Indexes and Constraints

USE hcl_sql_assessment;


-- Q28: Create a high salary employee view

CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT *
FROM Employee
WHERE Salary > 50000;


-- Q29: Retrieve records from the view

SELECT * FROM HighSalaryEmployees;


-- Q30: Create an index on City

CREATE INDEX idx_city
    ON Employee(City);

SHOW INDEX FROM Employee;

-- An index improves searching and filtering performance.
-- It is useful when a table contains many records.


-- Q31: Clustered and Non-Clustered Indexes

-- Clustered Index:
-- Determines how table records are organized.
-- In MySQL InnoDB, the primary key is the clustered index.

-- Non-Clustered Index:
-- A separate index that helps locate table records.
-- Example: idx_city created on the City column.
-- Implementation depends on the database system.


-- Q32: Create a table with multiple constraints

CREATE TABLE IF NOT EXISTS EmployeeDetails (
                                               Employee_ID INT PRIMARY KEY,
                                               Employee_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary > 0),
    Department_ID INT,
    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
    );

SHOW CREATE TABLE EmployeeDetails;


-- Q33: ON DELETE CASCADE

CREATE TABLE IF NOT EXISTS CascadeExample (
                                              ID INT PRIMARY KEY,
                                              Department_ID INT,
                                              FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
    ON DELETE CASCADE
    );

-- CASCADE automatically deletes related child records
-- when the parent department is deleted.


-- Q33: ON DELETE SET NULL

CREATE TABLE IF NOT EXISTS SetNullExample (
                                              ID INT PRIMARY KEY,
                                              Department_ID INT,
                                              FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
    ON DELETE SET NULL
    );

-- SET NULL changes the child Department_ID to NULL
-- when the parent department is deleted.


-- Q34: Invalid foreign key example

-- The following query fails because Department 999
-- does not exist in the Department table.

-- INSERT INTO Employee
-- (Employee_ID, Employee_Name, Department_ID, Salary, City)
-- VALUES (8, 'Rahul', 999, 45000, 'Hyderabad');

-- MySQL rejects the insertion due to a foreign key
-- constraint violation.


-- Verify created tables and view

SHOW FULL TABLES;