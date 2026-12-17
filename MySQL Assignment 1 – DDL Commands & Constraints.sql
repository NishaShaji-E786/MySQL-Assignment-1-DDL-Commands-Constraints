-- CREATE DATABASE
CREATE DATABASE employee;

Use employee;

CREATE TABLE departments (department_id INT,department_name VARCHAR(100));

CREATE TABLE location (location_id INT,location VARCHAR(30));

CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2)
);

-- Table Alteration (ALTER)
-- Add email column

ALTER TABLE employees
ADD COLUMN email VARCHAR(100);

-- Changed the width of designation column to  support a wider range of values
ALTER TABLE employees
MODIFY COLUMN designation VARCHAR(255);

-- Drop the age column
ALTER TABLE employees
DROP COLUMN age;

-- Rename hire_date to date_of_joining
ALTER TABLE employees
RENAME COLUMN hire_date TO date_of_joining;

-- Rename table names
RENAME TABLE
    departments TO Departments_Info,
    location TO Locations;
    
-- TRUNCATE TABLE
TRUNCATE TABLE employees;

-- DROP TABLE
DROP TABLE employees;
DROP DATABASE employee;

--  Database Recreation

DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- created table and set a primary key
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE);
    
    
    /* create automatically generate unique identifiers for each location
    and no null or dupliacate */
    
    CREATE TABLE location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE);
    
    /*Guarantee that each employee has a distinct identifier. 
⦿  Create a restriction to ensure that the employee's name is always 
provided. 
⦿  Limit the acceptable values for the "gender" field to only 'M' or 'F'. 
⦿  Enforce a condition to ensure that the employee's age is 18 or above. 
⦿  Automatically assign the current date to the "hire_date" field if not 
specified. 
⦿  Establish links between the "department_id" and "location_id" fields in 
the "employees" table and their respective tables.*/

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2),
    CONSTRAINT fk_emp_dept
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_emp_loc
        FOREIGN KEY (location_id) REFERENCES location(location_id));