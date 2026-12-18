
/***DDL Commands***/

CREATE DATABASE employee;
USE employee;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_employee_location
        FOREIGN KEY (location_id) REFERENCES location(location_id)
);
ALTER TABLE employees
ADD COLUMN email VARCHAR(255);

ALTER TABLE employees
MODIFY COLUMN designation VARCHAR(255);

ALTER TABLE employees
DROP COLUMN age;

ALTER TABLE employees
RENAME COLUMN hire_date TO date_of_joining;


RENAME TABLE departments TO Departments_Info;

RENAME TABLE location TO Locations;

TRUNCATE TABLE employees;

DROP TABLE employees;

DROP DATABASE employee;

/**– Constraints***/

DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_department_name UNIQUE (department_name)
);


CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT chk_employee_age CHECK (age >= 18),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_employee_location
        FOREIGN KEY (location_id) REFERENCES location(location_id)
);

INSERT INTO departments (department_name)
VALUES ('IT');

INSERT INTO location (location)
VALUES ('Thiruvananthapuram');

INSERT INTO employees
    (employee_name, gender, age, designation, department_id, location_id, salary)
VALUES
    ('Anu', 'F', 25, 'Software Developer', 1, 1, 45000.00);
    
    
    SHOW TABLES;

DESCRIBE departments;
DESCRIBE location;
DESCRIBE employees;

SELECT * FROM departments;
SELECT * FROM location;
SELECT * FROM employees;



