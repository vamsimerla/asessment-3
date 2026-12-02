-- HCL SQL Assessment 3
-- Part C: Joins and Aggregations

USE hcl_sql_assessment;


-- Q18: INNER JOIN
-- Display employee names with department names

SELECT e.Employee_Name, d.Department_Name
FROM Employee e
         INNER JOIN Department d
                    ON e.Department_ID = d.Department_ID;


-- Q19: LEFT JOIN
-- Display all employees, including unassigned employees

SELECT e.Employee_Name, d.Department_Name
FROM Employee e
         LEFT JOIN Department d
                   ON e.Department_ID = d.Department_ID;


-- Q20: RIGHT JOIN
-- Display all departments, including empty departments

SELECT e.Employee_Name, d.Department_Name
FROM Employee e
         RIGHT JOIN Department d
                    ON e.Department_ID = d.Department_ID;


-- Q21: FULL OUTER JOIN using UNION
-- MySQL does not directly support FULL OUTER JOIN

SELECT e.Employee_ID, e.Employee_Name,
       d.Department_ID, d.Department_Name
FROM Employee e
         LEFT JOIN Department d
                   ON e.Department_ID = d.Department_ID

UNION

SELECT e.Employee_ID, e.Employee_Name,
       d.Department_ID, d.Department_Name
FROM Employee e
         RIGHT JOIN Department d
                    ON e.Department_ID = d.Department_ID;


-- Q22: Employee count for each department

SELECT d.Department_Name,
       COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
         LEFT JOIN Employee e
                   ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;


-- Q23: Average salary for each department

SELECT d.Department_Name,
       AVG(e.Salary) AS Average_Salary
FROM Department d
         LEFT JOIN Employee e
                   ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;


-- Q24: Departments having more than one employee

SELECT d.Department_Name,
       COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
         INNER JOIN Employee e
                    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1;


-- Q25: Maximum and minimum salary

SELECT MAX(Salary) AS Maximum_Salary,
       MIN(Salary) AS Minimum_Salary
FROM Employee;


-- Q26: Total salary expenditure by department

SELECT d.Department_Name,
       COALESCE(SUM(e.Salary), 0) AS Total_Salary
FROM Department d
         LEFT JOIN Employee e
                   ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;


-- Q27: Count employees earning more than 50000

SELECT d.Department_Name,
       COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
         LEFT JOIN Employee e
                   ON d.Department_ID = e.Department_ID
                       AND e.Salary > 50000
GROUP BY d.Department_ID, d.Department_Name;