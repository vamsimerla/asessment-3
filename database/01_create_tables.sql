-- HCL SQL Assessment 3
-- Database and Table Creation

CREATE DATABASE IF NOT EXISTS hcl_sql_assessment;

USE hcl_sql_assessment;

-- Create Department Table

CREATE TABLE IF NOT EXISTS Department (
                                          Department_ID INT PRIMARY KEY,
                                          Department_Name VARCHAR(100) NOT NULL
    );

-- Create Employee Table

CREATE TABLE IF NOT EXISTS Employee (
                                        Employee_ID INT PRIMARY KEY,
                                        Employee_Name VARCHAR(100) NOT NULL,
    Department_ID INT,
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary > 0),
    City VARCHAR(100),
    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
    );

-- Create Project Table

CREATE TABLE IF NOT EXISTS Project (
                                       Project_ID INT PRIMARY KEY,
                                       Project_Name VARCHAR(100) NOT NULL,
    Department_ID INT,
    Budget DECIMAL(12,2),
    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
    );

-- Verify created tables

SHOW TABLES;

DESC Department;
DESC Employee;
DESC Project;