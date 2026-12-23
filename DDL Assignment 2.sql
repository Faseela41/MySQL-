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
   
   CREATE TABLE location(
   location_id INT PRIMARY KEY,
   city varchar (100),
   state VARCHAR (100),
   country VARCHAR (100)
   );
   
   CREATE TABLE employees(
   empl_id INT PRIMARY KEY,
   empl_name VARCHAR(100) not null,
   age INT CHECK (age>=18),
   gender CHAR(1) CHECK (gender in ('M','F')),
   hire_date date DEFAULT (current_date),
   department_id INT,
   location_id INT,
   designation VARCHAR(100),
   salary decimal (10,2),
   CONSTRAINT fk_emp_dept FOREIGN KEY(department_id) REFERENCES departments(department_id),
   CONSTRAINT fk_emp_loc FOREIGN KEY (location_id) REFERENCES location(location_id)
   );
   

INSERT INTO departments (department_id, department_name)
VALUES
(1, 'ENGINEERING'),
(2, 'IT'),
(3, 'SALES'),
(4,  'MARKETING'),
(5, ' ANALYTICS');


INSERT INTO location (location_id, city, state, country)
values
(1, 'kozhikode', 'kerala', 'india'),
(2, 'kochi', 'kerala', 'india'),
(3, 'bengaluru', 'karnataka', 'india'),
(4, 'pune' , 'maharashtra', 'india'),
(5, 'mumbai', 'maharashtra', 'india'),
(6, 'chennai', 'thamilnadu', ' indian');

INSERT INTO employees 
 (empl_id,empl_name,age,gender,hire_date,department_id,location_id,designation,salary)
 VALUES
 (101,'ASHA',23,'F','2014-12-03',1,1,'data analyst',65000.0),
 (102,'MEENU',28,'F','2015-11-18',2,2,null,55000.00),
 (103,'RAHUL',25,'M','2015-09-01',5,3,'junior data analyst',30000.00),
 (104,'RAJ',30,'M','2018-03-18',4,5,'marketing analyst',50000.00),
 (105,'KRISHNAN',27,'M','2018-12-29',1,6,'software engineer',40000.00),
 (106,'SEETHA',26,'F','2019-05-17',3,1,null,30000.00),
 (107,'MANU',28,'M','2019-10-02',5,4,null,40000.00),
 (108,'KARAN',26,'M','2010-01-23',2,5,'data analyst',65000.00),
 (109,'LAKSHMI',31,'M','2010-03-12',4,1,NULL,50000.00),
 (110,'SANJU',24,'M','2010-10-21',3,2,'sales executive',40000.00);
 
 
 SELECT * FROM employees;
 
 SELECT DISTINCT salary FROM employees;
 SELECT DISTINCT designation FROM employees;
 SELECT DISTINCT gender, designation FROM employees;
 SELECT DISTINCT department_id  from employees;
 
 SELECT empl_id AS employee_id FROM employees;
 
 SELECT empl_id,empl_name,age AS employee_age,
 salary AS employee_salary
 from employees;
 
 SELECT * from employees where salary> 50000
 AND hire_date <'2016-01-01';
 
 SELECT* FROM employees
 WHERE designation is NULL;
 
  SET SQL_SAFE_UPDATES =0;
  
  UPDATE employees
  SET designation = 'data scientist'
  WHERE designation IS NULL;
   
 SET SQL_SAFE_UPDATES =1;
  
SELECT empl_id,empl_name,designation
FROM employees WHERE designation='data scientist';

-- sorting and grouping data

SELECT * FROM employees
ORDER BY department_id ASC, salary DESC;

SELECT * FROM employees
WHERE hire_date BETWEEN '2018-01-01 ' AND '2018-12-31'
ORDER BY hire_date ASC LIMIT 5;

-- Aggregate functions

SELECT d.department_name, SUM(e.salary) AS tatal_sales_salary
FROM employees AS e JOIN departments AS d 
ON e. department_id = d. department_id
WHERE d. department_name = 'sales'
GROUP BY d. department_name;

-- minimum age
SELECT min(age) AS minimum_age 
FROM employees;

-- group by
SELECT l. location_id, l. city, MAX(e.salary) AS max_salary
FROM employees AS e JOIN location AS l
ON e.location_id = l.location_id
GROUP BY l.location_id , l.city;

SELECT designation,AVG(salary) AS avg_salary FROM employees
WHERE designation like '%analyst%'
GROUP BY designation;

-- having
SELECT department_id ,
COUNT(*) AS employee_count
FROM employees 
GROUP BY department_id HAVING COUNT(*) > 3;

SELECT location_id, AVG(age) AS avg_female_age
from employees WHERE gender = 'F' 
GROUP BY location_id HAVING AVG(age) < 30;

-- joins
 
 SELECT e. empl_name, e. designation, d. department_name
 from employees AS e INNER JOIN departments AS d
 ON e. department_id = d. department_id;
 
 SELECT d. department_name,
 count(e.empl_id) AS total_employees
 FROM departments AS d LEFT JOIN employees AS e
 ON d. department_id = e.department_id
 GROUP BY d. department_id, d. department_name;
 
 SELECT l.city, e.empl_name
 FROM employees AS e RIGHT JOIN location AS l
 ON e.location_id = l.location_id;

 