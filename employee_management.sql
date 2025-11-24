-- Create database
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- Create table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);

-- Insert records
INSERT INTO Employees VALUES
(101, 'Gopi', 'IT', 45000),
(102, 'Ravi', 'HR', 38000),
(103, 'Meena', 'Finance', 50000),
(104, 'Arjun', 'IT', 52000);

-- Select all employees
SELECT * FROM Employees;

-- Select with conditions
SELECT EmpName, Salary FROM Employees WHERE Salary > 40000;

-- Update salary
UPDATE Employees 
SET Salary = Salary + 5000 
WHERE Department = 'IT';

-- Delete a record
DELETE FROM Employees WHERE EmpID = 102;

-- Count employees in each department
SELECT Department, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Department;
