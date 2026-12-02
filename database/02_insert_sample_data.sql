-- HCL SQL Assessment 3
-- Insert Sample Data

USE hcl_sql_assessment;

-- Insert Department records

INSERT INTO Department (Department_ID, Department_Name)
VALUES
    (101, 'CSE'),
    (102, 'ECE'),
    (103, 'EEE'),
    (104, 'IT');

-- Insert Employee records

INSERT INTO Employee
(Employee_ID, Employee_Name, Department_ID, Salary, City)
VALUES
    (1, 'Ravi', 101, 45000, 'Vijayawada'),
    (2, 'Priya', 102, 55000, 'Hyderabad'),
    (3, 'Kiran', 101, 60000, 'Guntur'),
    (4, 'Sita', 103, 40000, 'Vijayawada'),
    (5, 'Arjun', NULL, 35000, 'Chennai'),
    (6, 'Meena', 104, 65000, 'Hyderabad');

-- Insert Project records

INSERT INTO Project
(Project_ID, Project_Name, Department_ID, Budget)
VALUES
    (201, 'Automation', 101, 500000),
    (202, 'AI Project', 102, 800000),
    (203, 'Cloud Migration', 104, 600000),
    (204, 'Security Testing', 101, 400000);

-- Display inserted records

SELECT * FROM Department;

SELECT * FROM Employee;

SELECT * FROM Project;