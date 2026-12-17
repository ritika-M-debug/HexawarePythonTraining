-- Step 1: Create and select a database
CREATE DATABASE sql_training;
USE sql_training;

CREATE TABLE departments (
 dept_id INT PRIMARY KEY,
 dept_name VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE employees (
 emp_id INT PRIMARY KEY,
 emp_name VARCHAR(50) NOT NULL,
 dept_id INT,
 salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
 city VARCHAR(40),
 FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);


INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Sales');

INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city) VALUES
(101, 'Asha', 1, 60000, 'Bangalore'),
(102, 'Ravi', 2, 45000, 'Mysore'),
(103, 'Neha', 1, 75000, 'Bangalore'),
(104, 'Kiran', 3, 50000, 'Pune'),
(105, 'Meera', 2, 55000, 'Bangalore'),
(106, 'Arjun', NULL, 40000, NULL);

SELECT * FROM employees ORDER BY emp_id;


CREATE TABLE emp_schema (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(50) NOT NULL,
 email VARCHAR(100) UNIQUE,
 age INT CHECK (age >= 18),
 salary DECIMAL(10,2) DEFAULT 30000.00,
 city VARCHAR(40) DEFAULT 'Bangalore'
);

ALTER TABLE emp_schema ADD phone VARCHAR(15);
ALTER TABLE emp_schema MODIFY phone VARCHAR(20);
ALTER TABLE emp_schema RENAME COLUMN phone TO mobile;
DESCRIBE emp_schema;


ALTER TABLE emp_schema ALTER COLUMN city SET DEFAULT 'Pune';
ALTER TABLE emp_schema ALTER COLUMN city DROP DEFAULT;
ALTER TABLE emp_schema
 ADD CONSTRAINT chk_salary CHECK (salary >= 0);
ALTER TABLE emp_schema DROP CHECK chk_salary;



ALTER TABLE emp_schema DROP COLUMN mobile;
RENAME TABLE emp_schema TO emp_schema_v2;
SHOW TABLES;
RENAME TABLE emp_schema_v2 TO emp_schema;


INSERT INTO emp_schema (name, age) VALUES ('Demo', 25);
SELECT COUNT(*) FROM emp_schema;
TRUNCATE TABLE emp_schema;
SELECT COUNT(*) FROM emp_schema;


DROP TABLE emp_schema;
SHOW TABLES;


CREATE VIEW high_earners AS
SELECT emp_id, emp_name, salary
FROM employees WHERE salary >= 60000;

SELECT * FROM high_earners ORDER BY emp_id;
DROP VIEW high_earners;


CREATE INDEX idx_emp_salary ON employees(salary);
SHOW INDEX FROM employees;
DROP INDEX idx_emp_salary ON employees;


SELECT * FROM employees WHERE emp_id = 106;
START TRANSACTION;
DELETE FROM employees WHERE emp_id = 106;
ROLLBACK;


START TRANSACTION;
INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city)
VALUES (107, 'Vijay', 1, 48000, 'Bangalore');
INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city) VALUES
(108, 'Divya', 2, 52000, 'Mysore'),
(109, 'Suman', NULL, 42000, NULL);
SELECT emp_id, emp_name, salary
FROM employees WHERE emp_id >= 107
ORDER BY emp_id;
ROLLBACK;

SELECT * FROM employees WHERE emp_id = 101;

START TRANSACTION;
UPDATE employees SET salary = 65000 WHERE emp_id = 101;
UPDATE employees SET city = 'Mysore', dept_id = 2
WHERE emp_id = 101;
SELECT * FROM employees WHERE emp_id = 101;
ROLLBACK;


START TRANSACTION;
DELETE FROM employees WHERE emp_id = 106;
SELECT COUNT(*) AS remaining FROM employees;
ROLLBACK;
SELECT COUNT(*) AS restored FROM employees;


CREATE TABLE employee_archive LIKE employees;
INSERT INTO employee_archive
SELECT * FROM employees WHERE salary >= 60000;
SELECT emp_id, emp_name FROM employee_archive
ORDER BY emp_id;


START TRANSACTION;
INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city)
VALUES (101, 'Asha', 1, 62000, 'Bangalore')
ON DUPLICATE KEY UPDATE salary = 62000;
SELECT salary FROM employees WHERE emp_id = 101;
ROLLBACK;

REPLACE INTO employee_archive
(emp_id, emp_name, dept_id, salary, city)
VALUES (101, 'Asha', 1, 63000, 'Bangalore');
SELECT salary FROM employee_archive WHERE emp_id = 101;
DROP TABLE employee_archive;



SELECT * FROM employees ORDER BY emp_id;
SELECT emp_name, salary FROM employees
ORDER BY emp_id;
SELECT emp_name AS employee,
 salary AS monthly_salary
FROM employees ORDER BY emp_id;
SELECT DISTINCT dept_id FROM employees
ORDER BY dept_id;


SELECT emp_name, salary * 12 AS annual_salary
FROM employees WHERE emp_id = 101;


-- Salary filter
SELECT emp_name FROM employees WHERE salary >= 55000;
-- Multiple conditions
SELECT emp_name FROM employees
WHERE city = 'Bangalore' AND salary > 55000;
SELECT emp_name FROM employees
WHERE city = 'Pune' OR city = 'Mysore';
SELECT emp_name FROM employees
WHERE salary BETWEEN 45000 AND 55000;

SELECT emp_name FROM employees WHERE dept_id IN (1, 3);
SELECT emp_name FROM employees WHERE emp_name LIKE 'A%';
SELECT emp_name FROM employees WHERE dept_id IS NULL;

SELECT emp_name, salary FROM employees
ORDER BY salary DESC, emp_id ASC LIMIT 3;
SELECT emp_name FROM employees
ORDER BY emp_id LIMIT 2 OFFSET 2;

SELECT UPPER(emp_name), LOWER(city),
 CHAR_LENGTH(emp_name), ROUND(salary, 0)
FROM employees WHERE emp_id = 101;
SELECT NOW() AS current_datetime, CURDATE() AS today;
SELECT emp_name, COALESCE(city, 'Unknown') AS city_name
FROM employees WHERE emp_id = 106;


SELECT COUNT(*) AS total,
 COUNT(dept_id) AS assigned,
 SUM(salary) AS total_salary,
 ROUND(AVG(salary), 2) AS avg_salary,
 MIN(salary) AS min_salary,
 MAX(salary) AS max_salary
FROM employees;


select dept_id, COUNT(*) AS employee_count,
 ROUND(AVG(salary), 2) AS avg_salary
FROM employees
WHERE dept_id IS NOT NULL
GROUP BY dept_id
HAVING COUNT(*) >= 2
ORDER BY dept_id;

SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d ON e.dept_id = d.dept_id
ORDER BY d.dept_id, e.emp_id;


SELECT COUNT(*) AS pairs
FROM employees CROSS JOIN departments;
SELECT d.dept_name FROM departments d
LEFT JOIN employees e ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;


SELECT emp_name, salary FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;


SELECT emp_name FROM employees
WHERE dept_id IN (
 SELECT dept_id FROM departments WHERE dept_name = 'IT'
);
SELECT d.dept_name FROM departments d
WHERE EXISTS (
 SELECT 1 FROM employees e WHERE e.dept_id = d.dept_id
);

SELECT dept_id FROM employees WHERE dept_id IS NOT NULL
UNION
SELECT dept_id FROM departments
ORDER BY dept_id;
SELECT dept_id FROM employees WHERE dept_id IS NOT NULL
UNION ALL
SELECT dept_id FROM departments
ORDER BY dept_id;


SELECT e.emp_name, d.dept_name FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
UNION ALL
SELECT e.emp_name, d.dept_name FROM departments d
LEFT JOIN employees e ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;

WITH avg_pay AS (SELECT AVG(salary) AS av FROM employees)
SELECT e.emp_name FROM employees e CROSS JOIN avg_pay
WHERE e.salary > avg_pay.av;
SELECT emp_name, salary,
 RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees ORDER BY salary_rank;


CREATE TABLE bank_accounts (
 account_id INT PRIMARY KEY,
 holder VARCHAR(40) NOT NULL,
 balance DECIMAL(10,2) NOT NULL CHECK (balance >= 0)
) ENGINE=InnoDB;
INSERT INTO bank_accounts VALUES
(1, 'Asha', 10000), (2, 'Ravi', 5000);


START TRANSACTION;
UPDATE bank_accounts SET balance = balance - 2000
WHERE account_id = 1;
UPDATE bank_accounts SET balance = balance + 2000
WHERE account_id = 2;
SELECT * FROM bank_accounts ORDER BY account_id;
COMMIT;


START TRANSACTION;
UPDATE bank_accounts SET balance = balance - 1000
WHERE account_id = 1;
ROLLBACK;
SELECT * FROM bank_accounts ORDER BY account_id;


START TRANSACTION;
UPDATE bank_accounts SET balance = balance + 500
WHERE account_id = 1;
SAVEPOINT after_deposit;
UPDATE bank_accounts SET balance = balance - 1000
WHERE account_id = 2;
ROLLBACK TO SAVEPOINT after_deposit;
RELEASE SAVEPOINT after_deposit;
COMMIT;
SELECT * FROM bank_accounts ORDER BY account_id;


SELECT @@autocommit;
SET autocommit = 0;
UPDATE bank_accounts SET balance = balance + 100
WHERE account_id = 1;
ROLLBACK;
SET autocommit = 1;


SELECT @@transaction_isolation;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT * FROM bank_accounts WHERE account_id = 1
FOR UPDATE;
ROLLBACK;


