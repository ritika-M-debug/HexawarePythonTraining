
CREATE DATABASE subquery_demo;

USE subquery_demo;

CREATE TABLE department (
 dept_id INT PRIMARY KEY,
 dept_name VARCHAR(50)
);

CREATE TABLE employee (
 id INT PRIMARY KEY,
 name VARCHAR(50),
 salary INT,
 dept_id INT,
 FOREIGN KEY (dept_id)
 REFERENCES department(dept_id)
);

INSERT INTO department VALUES
(101, 'IT'), (102, 'HR'),
(103, 'Finance'), (104, 'Sales');

INSERT INTO employee VALUES
(1, 'Rahul', 30000, 101),
(2, 'Priya', 50000, 102),
(3, 'Ravi', 40000, 101),
(4, 'Sneha', 60000, 103),
(5, 'Kiran', 20000, 102);

SELECT * FROM employee;
SELECT * FROM department;

SELECT * FROM employee
WHERE salary = (
 SELECT MAX(salary) FROM employee
);

SELECT name, salary FROM employee
WHERE salary > (
 SELECT AVG(salary) FROM employee
);

SELECT * FROM employee
WHERE salary = (
 SELECT MIN(salary) FROM employee
);

SELECT name, dept_id FROM employee
WHERE dept_id IN (
 SELECT dept_id FROM department
 WHERE dept_name IN ('IT', 'HR')
);

SELECT name FROM employee
WHERE dept_id NOT IN (
 SELECT dept_id FROM department
 WHERE dept_name = 'IT'
);

SELECT d.dept_name FROM department d
WHERE EXISTS (
 SELECT 1 FROM employee e
 WHERE e.dept_id = d.dept_id
);

SELECT d.dept_name FROM department d
WHERE NOT EXISTS (
 SELECT 1 FROM employee e
 WHERE e.dept_id = d.dept_id
);

SELECT name, salary FROM employee
WHERE salary > ANY (
 SELECT salary FROM employee
 WHERE dept_id = 101
);

SELECT name, salary FROM employee
WHERE salary > ALL (
 SELECT salary FROM employee
 WHERE dept_id = 101
);

SELECT name, salary FROM employee
WHERE salary > (
 SELECT AVG(salary) FROM employee
 WHERE dept_id = (
	 SELECT dept_id FROM department
	 WHERE dept_name = 'IT'
	 )
);


 

SELECT * FROM employee
WHERE salary = (SELECT MIN(salary) FROM employee);

SELECT name FROM employee
WHERE salary < (SELECT AVG(salary) FROM employee);

SELECT name FROM employee
WHERE salary > (SELECT salary FROM employee WHERE id = 1);

SELECT name FROM employee
WHERE dept_id = (
 SELECT dept_id FROM department WHERE dept_name = 'HR'
);

SELECT name FROM employee
WHERE dept_id IN (
 SELECT dept_id FROM department
 WHERE dept_name IN ('IT', 'Finance')
);

SELECT d.dept_name FROM department d
WHERE NOT EXISTS (
 SELECT 1 FROM employee e WHERE e.dept_id = d.dept_id
);

SELECT name FROM employee
WHERE salary > ANY (
 SELECT salary FROM employee WHERE dept_id = 102
);

SELECT name FROM employee
WHERE salary > ALL (
 SELECT salary FROM employee WHERE dept_id = 102
);

SELECT MAX(salary) FROM employee
WHERE salary < (SELECT MAX(salary) FROM employee);

SELECT name FROM employee
WHERE salary = (SELECT salary FROM employee WHERE id = 3);

SELECT name FROM employee
WHERE salary = (SELECT MAX(salary) FROM employee);

SELECT name FROM employee
WHERE salary >= (SELECT AVG(salary) FROM employee);

SELECT name FROM employee
WHERE dept_id NOT IN (
 SELECT dept_id FROM department WHERE dept_name = 'IT'
);

SELECT d.dept_name FROM department d
WHERE EXISTS (
 SELECT 1 FROM employee e WHERE e.dept_id = d.dept_id
);

SELECT name FROM employee
WHERE salary < ANY (
 SELECT salary FROM employee WHERE dept_id = 101
);

SELECT name FROM employee
WHERE salary < ALL (
 SELECT salary FROM employee WHERE dept_id = 101
);

SELECT name FROM employee
WHERE salary > (
 SELECT AVG(salary) FROM employee WHERE dept_id = (
 SELECT dept_id FROM department WHERE dept_name = 'IT'
 )
);

SELECT name FROM employee
WHERE dept_id = (
 SELECT dept_id FROM employee WHERE id = 2
);

SELECT dept_name FROM department
WHERE dept_id NOT IN (
 SELECT dept_id FROM employee WHERE dept_id IS NOT NULL
);

SELECT e.name FROM employee e
WHERE e.salary > (
 SELECT AVG(x.salary) FROM employee x
 WHERE x.dept_id = e.dept_id
);
