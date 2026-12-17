# MySQL-Assignment-1-DDL-Commands-Constraints

This repository contains SQL scripts demonstrating Data Definition Language (DDL) commands and constraints in MySQL using an employee database schema.

Database Schema

The project uses three relational tables:

departments: Stores department details (department_id, department_name).

location: Stores office locations (location_id, location).

employees: Stores employee records linked to departments and locations (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary).

Topics Covered

1. DDL Commands

CREATE: Creating the employee database and initial tables.

ALTER: Adding the email column, modifying designation length, dropping age, and renaming hire_date to date_of_joining.

RENAME: Renaming departments to Departments_Info and location to Locations.

TRUNCATE: Clearing all records from employees while preserving its structure.

DROP: Dropping the employees table and the employee database.

2. Constraints

PRIMARY KEY: Uniquely identifying rows in departments, location, and employees.

AUTO_INCREMENT: Automatically generating sequential IDs for location_id.

NOT NULL & UNIQUE: Preventing missing or duplicate values for department_name, location, and employee_name.

ENUM: Restricting gender values to 'M' or 'F'.

CHECK: Ensuring employee age is 18 or older.

DEFAULT: Automatically setting hire_date to the current date when omitted.

FOREIGN KEY: Linking department_id and location_id in employees to their respective parent tables.

How to Run

Open MySQL Workbench or your MySQL CLI.

Execute the SQL script file(s) sequentially.

Verify the table structures using:

USE employee;
SHOW TABLES;
DESCRIBE employees;
