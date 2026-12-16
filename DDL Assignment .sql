  CREATE DATABASE employee;
   USE employee;
   
   CREATE TABLE departments(
   department_id INT PRIMARY KEY,
   department_name VARCHAR(100) not null UNIQUE
   );
  
  SHOW TABLES;
  
   USE employee;
   CREATE TABLE location(
  location_id INT PRIMARY key,
  city VARCHAR (50) not null,
  state VARCHAR (50),
  country VARCHAR(100) DEFAULT 'India' ,
  department_id INT,
  FOREIGN KEY (department_id) REFERENCES departments (department_id)
  );
  SHOW TABLES;
 SHOW TABLES;
 
 USE employee;
 show tables;
 DESC departments;
 DESC location;
 DESC employees;
  SHOW CREATE TABLE employees;
  
   USE employee;
 
 INSERT INTO departments (department_id, department_name)
VALUES
(1, " IT" ),
(2, " MARKETING"),
(3, "HR"),
(4, "sales"),
(5, "production");
 
   SELECT * from departments;
   
   INSERT INTO location (location_id, city, state, country, department_id)
VALUES  
(101, "kochi", "kerala" ,"india" ,1),
(102, "chennai", "tamil nadu","india",2),
(103, "aluva", "kerala", "india",3),
(104, "mumbai", "maharashtra","india", 4),
(105,  "pune", "maharastra", "india",5);

   USE employee;
   INSERT INTO employees (
   empl_id, empl_name, age, hire_date, department_id, location_id)
   VALUES
   (2, 'Diya nair', 27,'2026-10-13', 2, 102);
      INSERT INTO employees (
   empl_id, empl_name, age, hire_date, department_id, location_id)
   VALUES
   (3, 'Krishna das', 25, DEFAULT, 3, 103),
   (4, 'Anu varghese', 29, DEFAULT, 4,104),
   (5, 'meena kannan',26, DEFAULT, 5, 105);
   
   select * from employees;
   USE employee;
   ALTER TABLE employees
   MODIFY COLUMN gender ENUM('M','F') NULL;
    
    UPDATE employees SET gender ='M' WHERE empl_id =1;
    UPDATE employees SET gender ='f' WHERE empl_id =2;
    UPDATE employees SET gender ='M' WHERE empl_id =3;
    UPDATE employees SET gender = 'F' WHERE empl_id =4;
    UPDATE employees SET gender = 'F' WHERE empl_id =5;
    
    SELECT* from employees;
    SELECT * from departments;
    SELECT* FROM location;
    select * from employees;
    
    -- add a new column named "email" to the employees table
    ALTER TABLE employees
    add COLUMN email VARCHAR (100);
    
    ALTER TABLE employees
    add COLUMN designation VARCHAR(50);
    
    -- modify the data type of 'designnation' to support a wider range of value 
    ALTER TABLE employees
    MODIFY column designation VARCHAR(150);
    
    -- RENAME
    ALTER TABLE employees
    RENAME COLUMN hire_date TO date_of_joining;
     
	RENAME TABLE departments to department_info;
    RENAME TABLE location to locations;
    select * from department_info;
    SELECT* from locations;
    
    DROP DATABASE if EXISTS employee;
    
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
    
    SHOW create TABLE departments;
    SHOW CREATE TABLE location;
    SHOW CREATE TABLE employees;
    
    DROP DATABASE if EXISTS employee;
    truncate table employee; 
    
   