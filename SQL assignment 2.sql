CREATE DATABASE IF NOT EXISTS employee;
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    age INT CHECK (age >= 18),
    designation VARCHAR(100),
    hire_date DATE DEFAULT (CURRENT_DATE()),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

ALTER TABLE employees ADD COLUMN email VARCHAR(100);

ALTER TABLE employees MODIFY COLUMN designation VARCHAR(150);

ALTER TABLE employees DROP COLUMN age;

ALTER TABLE employees CHANGE hire_date date_of_joining DATE DEFAULT (CURRENT_DATE());



USE employee;

RENAME TABLE departments TO departments_info;

RENAME TABLE location TO locations;

-- Truncate employee table

USE employee;

TRUNCATE TABLE employees;

SELECT * FROM employees;

-- recreate employee table

drop database if exists employee;
create	database employee;
use	employee ; 

create  table department (
        department_id int primary key,
        department_name varchar (100) unique not null
        );

create table location (
       location_id int auto_increment key,
       location_name varchar (150) unique not null
       );
       
-- recreates employees table

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    age INT CHECK (age >= 18),
    designation VARCHAR(150),
    hire_date DATE DEFAULT (CURRENT_DATE()),
    email VARCHAR(100),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

drop database if exists employee;

--  Drop and recreate the database

DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee

--  Create departments table

create  table departments (
        department_id int primary key,
        department_name varchar (100) unique not null
        );	

--  Create location table
CREATE TABLE location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) UNIQUE NOT NULL
);

--  Create employees table with all constraints

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    age INT CHECK (age >= 18),
    designation VARCHAR(150),
    hire_date DATE DEFAULT (CURRENT_DATE()),
    email VARCHAR(100),
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

-- Insert into departments

INSERT INTO departments (department_id, department_name)
VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT');

SELECT * FROM employees;

-- insert into location

INSERT INTO location (location_name)
VALUES
('New York'),
('Bangalore'),
('Dubai');

-- insert into employees

INSERT INTO employees (
    employee_id, name, gender, age, designation,
    email, department_id, location_id
) VALUES
(101, 'Ahmed Khan', 'M', 25, 'Software Engineer', 'ahmed.khan@example.com', 3, 1),
(102, 'Fatima Noor', 'F', 30, 'HR Manager', 'fatima.noor@example.com', 1, 2),
(103, 'John David', 'M', 22, 'Accountant', 'john.david@example.com', 2, 3);

SELECT * FROM employees;

-- from 2nd assignment --
-- distinct value --

USE employee;

DESCRIBE employees;

alter table employees add column salary int ;

DESCRIBE employees;

UPDATE employees SET salary = 60000 WHERE employee_id = 101;
UPDATE employees SET salary = 55000 WHERE employee_id = 102;
UPDATE employees SET salary = 50000 WHERE employee_id = 103;

DESCRIBE employees;

SELECT * FROM employees;

SELECT DISTINCT salary FROM employees;

-- step 2 --
--  Using AS to Alias columns --

USE employee;

SELECT 
    name,
    age AS Employee_Age,
    salary AS Employee_Salary
FROM employees;

-- step 3 --
-- where clauses --


SELECT * 
FROM employees
WHERE salary > 50000 
  AND hire_date < '2016-01-01';
  
SELECT * 
FROM employees
WHERE salary > 50000;

-- step 3.1 --

SELECT * 
FROM employees
WHERE designation IS NULL;

UPDATE employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

UPDATE employees
SET designation = 'Data Scientist'
WHERE employee_id = 103;

UPDATE employees
SET designation = 'Data Analyst'
WHERE employee_id = 102;

UPDATE employees
SET designation = 'Business analyst'
WHERE employee_id = 101;





SELECT * FROM employees;

-- step 4 --
--  Sorting and limiting data --

INSERT INTO employees (
    employee_id, name, gender, age, designation, hire_date,
    email, department_id, location_id, salary
) VALUES
(104, 'Sara Thomas', 'F', 27, 'Data Analyst', '2018-01-15', 'sara.thomas@example.com', 2, 1, 52000),
(105, 'Mohammed Ali', 'M', 35, 'Project Manager', '2016-06-10', 'm.ali@example.com', 3, 2, 75000),
(106, 'Nina Das', 'F', 29, 'System Analyst', '2017-12-01', 'nina.das@example.com', 1, 3, 58000),
(107, 'Ravi Menon', 'M', 26, 'Business Analyst', '2018-05-09', 'ravi.menon@example.com', 2, 1, 51000),
(108, 'Zara Sheikh', 'F', 24, 'Junior Developer', '2018-02-20', 'zara.sheikh@example.com', 3, 2, 46000),
(109, 'Adil Farooq', 'M', 30, 'Data Scientist', '2019-07-18', 'adil.farooq@example.com', 1, 3, 67000),
(110, 'Sneha Pillai', 'F', 28, 'HR Specialist', '2018-11-10', 'sneha.p@example.com', 2, 1, 48000),
(111, 'Joel Dsouza', 'M', 31, 'Network Engineer', '2017-03-30', 'joel.d@example.com', 3, 2, 59000),
(112, 'Lina Joseph', 'F', 23, 'Intern', '2020-08-01', 'lina.joseph@example.com', 1, 3, 30000),
(113, 'Amir Hussain', 'M', 34, 'Team Lead', '2015-09-25', 'amir.h@example.com', 2, 1, 80000);

SELECT * FROM employees;


select *
from employees 
order by department_id ASC, salary DESC;

-- step 4.1 --

Select *
from employees
where year(hire_date) = 2018
order by hire_date ASC
Limit 5;

-- step 5 --
-- Aggregate Functions --

SELECT SUM(salary) AS Total_Finance_Salary
FROM employees
WHERE department_id = 2;

SELECT * FROM departments;

Select min(age) as Youngest_Employee
From employees;

-- step 6  --
-- group by queries --

SELECT 
    l.location_name,
    MAX(e.salary) AS MAX_Salary
FROM employees e
JOIN location l ON e.location_id = l.location_id
GROUP BY l.location_name;

use employee;

SELECT 
    designation,
    AVG(salary) AS Avg_Salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

-- step 7 --
-- HAVING clause --

SELECT 
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) < 3;

SELECT 
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) < 3;

-- View employee count per department

SELECT 
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;


-- step 8 --
-- joins --

SELECT 
    l.location_name,
    AVG(e.age) AS avg_age
FROM employees e
JOIN location l ON e.location_id = l.location_id
WHERE e.gender = 'F'
GROUP BY l.location_name
HAVING AVG(e.age) < 30;

-- step 8.1 INNER , LEFT , RIGHT joins --

SELECT 
    e.name,
    e.designation,
    d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

SELECT 
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name;

-- testing 0 employees in left join

INSERT INTO departments (department_id, department_name)
VALUES (10, 'Research');

SELECT 
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name;

-- step 8.2 --

SELECT 
    l.location_name,
    e.name AS employee_name
FROM location l
RIGHT JOIN employees e ON l.location_id = e.location_id;

SELECT 
    l.location_name,
    e.name AS employee_name
FROM location l
LEFT JOIN employees e ON l.location_id = e.location_id;

-- completed --










































