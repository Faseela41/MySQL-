  CREATE DATABASE employee;
    USE employee;
    
     CREATE TABLE departments (
    department_id INT primary key,
    department_name VARCHAR(100)not null unique
    );
      CREATE table location(
    location_id INT PRIMARY KEY,
    location_name VARCHAR(100) not null UNIQUE
    );
	  CREATE TABLE employees (
    empl_id INT PRIMARY key,
    emply_name VARCHAR (100) not null,
    age INT check (age>=18),
    gender CHAR(1) check (gender IN('M' 'F')),
    hire_date DATE DEFAULT (current_date),
    department_id INT,
    location_id INT,
    CONSTRAINT fk_emp_dept
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_emp_loc
    FOREIGN KEY (location_id) REFERENCES location (location_id)
    );
       -- add a new column named "email" to the employees table
    ALTER TABLE employees
    add COLUMN email VARCHAR (100);
    
     ALTER TABLE employees
    add COLUMN designation VARCHAR(50);
    
      -- modify the data type of 'designnation' to support a wider range of value 
    ALTER TABLE employees
    MODIFY column designation VARCHAR(150);
    
    -- DROP 'age column (run after talking screenshort if needed)
    ALTER TABLE employees
    drop COLUMN age;
    
    -- RENAME TABLES 
    RENAME TABLE departments to departments_info;
    RENAME TABLE location to locations;
    
    -- TRUNCATE employee table 
    TRUNCATE TABLE employees;
    
    -- DROP employees TABLE
    DROP TABLE if EXISTS employees;
    
-- DROP database
   DROP DATABASE if EXISTS employee;
    
     CREATE DATABASE employee;
   USE employee;
   
     CREATE TABLE departments(
   department_id INT PRIMARY KEY,
   department_name VARCHAR(100) not null UNIQUE
   );
    SHOW TABLES;
    
    CREATE TABLE location(
  location_id INT PRIMARY key,
  city VARCHAR (50) not null,
  state VARCHAR (50),
  country VARCHAR(100) DEFAULT 'India' ,
  department_id INT,
  FOREIGN KEY (department_id) REFERENCES departments (department_id)
  );
   SHOW TABLES;
   
	CREATE TABLE employees (
    empl_id INT PRIMARY key,
    emply_name VARCHAR (100) not null,
    age INT check (age>=18),
    gender CHAR(1) check (gender IN('M' 'F')),
    hire_date DATE DEFAULT (current_date),
    department_id INT,
    location_id INT,
    CONSTRAINT fk_emp_dept
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT fk_emp_loc
    FOREIGN KEY (location_id) REFERENCES location (location_id)
    );
        USE employee;
	SHOW TABLES;
    SELECT * FROM departments;
    
    SHOW CREATE TABLE departments;
    SHOW CREATE TABLE location;
    SHOW CREATE TABLE employees;
    
    
 
    