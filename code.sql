CREATE DATABASE company;
USE company;
CREATE TABLE Department (
  Dept_ID INT PRIMARY KEY,
  Dept_Name VARCHAR(50)
);
CREATE TABLE Employee (
  Emp_ID INT PRIMARY KEY,
  Name VARCHAR(50) NOT NULL,
  DOB DATE,
  Gender VARCHAR(10),
  Dept_ID INT,
  Salary FLOAT,
  FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);
INSERT INTO Department VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

INSERT INTO Employee VALUES
(101, 'Diksha', '2005-01-14', 'Female', 1, 25000),
(102, 'pragati', '2003-05-20', 'female', 2, 30000),
(103, 'Sn=hreya', '2004-08-10', 'Female', 3, 28000);
SELECT * FROM Employee;

SELECT * FROM Employee
WHERE Emp_ID = 101;

UPDATE Employee
SET Salary = 35000
WHERE Emp_ID = 102;
SELECT * FROM Employee



SELECT Employee.Name, Department.Dept_Name
FROM Employee
INNER JOIN Department
ON Employee.Dept_ID = Department.Dept_ID;

SELECT AVG(Salary) AS Average_Salary FROM Employee;

