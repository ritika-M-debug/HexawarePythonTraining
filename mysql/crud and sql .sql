create database EmployeeDB;

use EmployeeDB;


create table Department(
	dept_id int primary key,
    dept_name varchar(50) not null unique
);

create table Employee(
	eid int primary key auto_increment,
    name varchar(100) not null,
    age int not null check (age between 18 and 65),
    salary decimal(10,2) not null check (salary>=0),
    designation varchar(50) not null,
    dept_id int,
    manager_id int,
    joining_date date not null,
    email varchar(100) unique,
    foreign key (dept_id) references Department(dept_id),
    foreign key (manager_id) references Employee(eid)
);


insert into Department values 
(10,'Engineering'),(20,'Quality Assurence'),
(30,'Operations'),(40,'Finance');


insert into Employee values 
(1,'Kiran',30,60000,'Manager',10,null,'2021-01-10','kiran@example.com'),
(2,'Arjun',35,75000,'Manager',30,null,'2020-03-15','arjun@example.com'),
(3,'Rahul',25,35000,'Developer',10,1,'2023-06-01','rahul@example.com'),
(4,'Priya',28,45000,'Tester',20,1,'2022-08-12','priya@example.com'),
(5,'Sneha',24,30000,'Developer',10,1,'2024-01-08','shena@example.com'),
(6,'Meera',29,50000,'Analyst',null,2,'2022-11-05','meera@example.com');


insert into Employee(name ,age, salary,designation,dept_id,joining_date) values 
('Anita ', 26,38000,'Tester',20,'2025-01-10');


insert into Employee(name ,age, salary,designation,joining_date) values
('Varun', 25,33000,'Developer','2025-02-01'), 
('Neha', 27,42000,'Tester','2025-02-02');



create temporary table ManagerName (name varchar(100));

insert into ManagerName (name)
select name from Employee where designation='Manager';

select* from ManagerName;


drop temporary table ManagerName;


-- 10
select * from Employee order by eid; 

-- 11
select name , salary from Employee order by eid;

-- 12
select * from Employee where eid=3;

-- 13
SELECT * FROM Employee WHERE name = 'Priya';

-- 14
SELECT name AS employee_name,
 salary * 12 AS annual_salary
FROM Employee WHERE eid = 3;

-- 15
SELECT name FROM Employee WHERE salary >= 45000;

-- 16
SELECT name FROM Employee
WHERE age > 25 AND salary > 40000;

-- 17
SELECT name FROM Employee
WHERE (designation='Manager' OR designation='Developer')
 AND salary >= 35000;
 
 -- 18
 SELECT name FROM Employee WHERE NOT designation='Manager';
 
 -- 19
SELECT name, salary FROM Employee
WHERE salary BETWEEN 30000 AND 50000;

-- 20
SELECT name, designation FROM Employee
WHERE designation IN ('Manager','Tester');

-- 21
SELECT name FROM Employee WHERE name LIKE 'S%';
SELECT name FROM Employee WHERE name LIKE '%a';
SELECT name FROM Employee WHERE name LIKE '%ra%';

-- 22
SELECT name FROM Employee WHERE name LIKE '_a%';

-- 23
SELECT name, joining_date FROM Employee
WHERE joining_date >= '2022-01-01'
 AND joining_date < '2023-01-01';

-- 24
SELECT name FROM Employee WHERE email IS NULL;
SELECT name FROM Employee WHERE dept_id IS NOT NULL;

-- 25
SELECT name, COALESCE(email, 'Not provided') AS contact
FROM Employee WHERE eid = 7;

-- 26
SELECT UPPER(name), CHAR_LENGTH(name),
 CONCAT(name, ' - ', designation) AS label
FROM Employee WHERE eid = 3;

-- 27
select ROUND(salary * 1.075, 2) AS proposed_salary,
 YEAR(joining_date) AS joined_year
FROM Employee WHERE eid = 3;

SELECT CURRENT_DATE();

-- 28
SELECT name, salary FROM Employee
ORDER BY salary DESC;

-- 29
SELECT name, designation, salary FROM Employee
ORDER BY designation ASC, salary DESC, eid ASC;

-- 30
SELECT name, salary FROM Employee
ORDER BY salary DESC, eid ASC LIMIT 3;

-- 31
SELECT eid, name FROM Employee
ORDER BY eid LIMIT 2 OFFSET 2;

-- 32
SELECT DISTINCT designation FROM Employee
ORDER BY designation;

-- 33. Update one employee by ID
START TRANSACTION;
SELECT eid,name,salary FROM Employee WHERE eid=3;
UPDATE Employee SET salary=50000 WHERE eid=3;
SELECT eid,name,salary FROM Employee WHERE eid=3;
ROLLBACK;

-- 34. Update multiple columns
START TRANSACTION;
UPDATE Employee
SET age=29, salary=55000, designation='Senior Tester'
WHERE eid=4;
SELECT * FROM Employee WHERE eid=4;
ROLLBACK;

-- 35. Increase salary for a group
START TRANSACTION;
UPDATE Employee SET salary=salary+5000
WHERE designation='Developer';
SELECT name,salary FROM Employee
WHERE designation='Developer';
ROLLBACK;

-- 36. Delete a single employee
START TRANSACTION;
SELECT * FROM Employee WHERE eid=5;
DELETE FROM Employee WHERE eid=5;
SELECT COUNT(*) FROM Employee;
ROLLBACK;

-- 37. Delete by condition
START TRANSACTION;
SELECT eid,name FROM Employee WHERE salary < 40000;
DELETE FROM Employee WHERE eid IN (3,5);
SELECT COUNT(*) FROM Employee;
ROLLBACK;

-- 38. Delete all records in a disposable table
CREATE TABLE Employee_DeleteLab (eid INT PRIMARY KEY);
INSERT INTO Employee_DeleteLab SELECT eid FROM Employee;
START TRANSACTION;
DELETE FROM Employee_DeleteLab WHERE eid IN (1,2,3,4,5,6);
SELECT COUNT(*) FROM Employee_DeleteLab;
ROLLBACK;
DROP TABLE Employee_DeleteLab;

-- 39. Create, add and modify a column
CREATE TABLE Employee_Lab (eid INT PRIMARY KEY,
 name VARCHAR(50) NOT NULL);
ALTER TABLE Employee_Lab ADD email VARCHAR(100);
ALTER TABLE Employee_Lab MODIFY name VARCHAR(150)
 NOT NULL;
DESC Employee_Lab;

-- 40. Rename a column, drop a column, rename a table
ALTER TABLE Employee_Lab RENAME COLUMN name TO emp_name;
ALTER TABLE Employee_Lab DROP COLUMN email;
RENAME TABLE Employee_Lab TO EmployeeDetails_Lab;

-- 41. TRUNCATE then DROP
TRUNCATE TABLE EmployeeDetails_Lab;
DROP TABLE EmployeeDetails_Lab;

-- 42. Count, sum, average, minimum and maximum
SELECT COUNT(*) AS total, COUNT(email) AS email_count,
 SUM(salary) AS total_salary, AVG(salary) AS avg_salary,
 MIN(salary) AS min_salary, MAX(salary) AS max_salary
FROM Employee;

-- 43. Count and total per designation
select designation, COUNT(*) AS total,
 SUM(salary) AS salary_total
FROM Employee GROUP BY designation
ORDER BY designation;

-- 44. WHERE versus HAVING
SELECT designation, COUNT(*) AS total
FROM Employee WHERE salary >= 30000
GROUP BY designation HAVING COUNT(*) > 1;

-- 45. Check foreign-key metadata
SHOW CREATE TABLE Employee;

-- 46. Identify employees without departments
SELECT eid,name FROM Employee WHERE dept_id IS NULL;

-- 47. INNER JOIN: only matching rows
SELECT e.name, d.dept_name
FROM Employee e
INNER JOIN Department d ON e.dept_id = d.dept_id
ORDER BY e.eid;

-- 48. LEFT JOIN: keep every employee
SELECT e.name, d.dept_name
FROM Employee e
LEFT JOIN Department d ON e.dept_id = d.dept_id
ORDER BY e.eid;

-- 49. RIGHT JOIN: keep all departments
SELECT e.name, d.dept_name
FROM Employee e RIGHT JOIN Department d
ON e.dept_id = d.dept_id
ORDER BY d.dept_id,e.eid;

-- 50. SELF JOIN: employee and manager
SELECT e.name AS employee, m.name AS manager
FROM Employee e LEFT JOIN Employee m
ON e.manager_id = m.eid ORDER BY e.eid;

-- 51. CROSS JOIN: every possible pair
SELECT COUNT(*) AS combinations
FROM Employee CROSS JOIN Department;

-- 52. Emulate FULL OUTER JOIN
SELECT e.name,d.dept_name FROM Employee e
LEFT JOIN Department d ON e.dept_id=d.dept_id
UNION ALL
SELECT e.name,d.dept_name FROM Employee e
RIGHT JOIN Department d ON e.dept_id=d.dept_id
WHERE e.eid IS NULL;

-- 53. Employees earning above average
SELECT name,salary FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);

-- 54. Second-highest distinct salary
SELECT MAX(salary) AS second_highest FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee);

-- 55. IN with a subquery
SELECT name FROM Employee WHERE dept_id IN
(SELECT dept_id FROM Department
WHERE dept_name IN ('Engineering','Operations'));

-- 56. EXISTS: correlated subquery
SELECT dept_name FROM Department d
WHERE EXISTS (SELECT 1 FROM Employee e
 WHERE e.dept_id=d.dept_id);

-- 57. NOT EXISTS: find empty departments
SELECT dept_name FROM Department d
WHERE NOT EXISTS (SELECT 1 FROM Employee e
 WHERE e.dept_id=d.dept_id);

-- 58. UNION: remove duplicate result rows
SELECT eid,name FROM Employee WHERE designation='Manager'
UNION
SELECT eid,name FROM Employee WHERE salary >= 60000;

-- 59. UNION ALL: preserve duplicates
SELECT eid,name FROM Employee WHERE designation='Manager'
UNION ALL
SELECT eid,name FROM Employee WHERE salary >= 60000;

-- 60. CASE: assign a salary category
select name, salary,
 CASE WHEN salary >= 60000 THEN 'High'
 WHEN salary >= 40000 THEN 'Medium'
 ELSE 'Entry' END AS salary_band
FROM Employee ORDER BY eid;

-- 61. ROLLBACK: undo an uncommitted change
START TRANSACTION;
UPDATE Employee SET salary=salary+1000 WHERE eid=3;
ROLLBACK;
SELECT salary FROM Employee WHERE eid=3;

-- 62. SAVEPOINT: partially undo a transaction
START TRANSACTION;
UPDATE Employee SET salary=36000 WHERE eid=3;
SAVEPOINT first_change;
UPDATE Employee SET salary=46000 WHERE eid=4;
ROLLBACK TO SAVEPOINT first_change;
SELECT eid,salary FROM Employee WHERE eid IN (3,4);
ROLLBACK;

-- 63. COMMIT: permanently save changes (lab copy)
CREATE TABLE CommitLab (eid INT PRIMARY KEY,
 salary DECIMAL(10,2));
INSERT INTO CommitLab SELECT eid,salary FROM Employee;
START TRANSACTION;
UPDATE CommitLab SET salary=salary+1000 WHERE eid=3;
COMMIT;
DROP TABLE CommitLab;

-- 64. Inspect current indexes
SHOW INDEX FROM Employee;

-- 65. Create an index on salary
CREATE INDEX idx_employee_salary ON Employee(salary);
EXPLAIN SELECT name,salary FROM Employee
WHERE salary >= 50000;

-- 66. Composite index: combined columns
CREATE INDEX idx_employee_role_salary
ON Employee(designation,salary);
EXPLAIN SELECT name FROM Employee
WHERE designation='Developer' AND salary>30000;

-- 67. Remove practice indexes
DROP INDEX idx_employee_salary ON Employee;
DROP INDEX idx_employee_role_salary ON Employee;

-- 68. Create and query a view
CREATE OR REPLACE VIEW EmployeeSummary AS
SELECT e.eid,e.name,e.salary,d.dept_name
FROM Employee e LEFT JOIN Department d
ON e.dept_id=d.dept_id;
SELECT * FROM EmployeeSummary ORDER BY eid;

-- 69. Filter the view
SELECT name,salary FROM EmployeeSummary
WHERE salary>=60000;

-- 70. Use a common table expression
WITH HighSalary AS (
 SELECT name,salary FROM Employee WHERE salary>=50000
)
SELECT * FROM HighSalary ORDER BY salary DESC;

-- 71. Remove the practice view
DROP VIEW EmployeeSummary;

-- 72. Rank employees by salary
SELECT name,salary,
 ROW_NUMBER() OVER(ORDER BY salary DESC,eid) AS row_num,
 DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM Employee ORDER BY salary DESC,eid;

-- 73. Compare each salary with its group average
SELECT name,designation,salary,
 AVG(salary) OVER(PARTITION BY designation) AS role_avg
FROM Employee ORDER BY eid;

-- 74. Highest-paid employee per designation
WITH ranked AS (
 SELECT name,designation,salary,
 ROW_NUMBER() OVER(PARTITION BY designation
 ORDER BY salary DESC,eid) AS rn
 FROM Employee
)
SELECT name,designation,salary FROM ranked WHERE rn=1;

-- 75. Create a reusable procedure
DELIMITER //
CREATE PROCEDURE GetAllEmployees()
BEGIN
 SELECT eid,name,salary FROM Employee ORDER BY eid;
END //
DELIMITER ;
CALL GetAllEmployees();

-- 76. Procedure with an input parameter
DELIMITER //
CREATE PROCEDURE GetEmployeeById(IN p_eid INT)
BEGIN
 SELECT * FROM Employee WHERE eid=p_eid;
END //
DELIMITER ;
CALL GetEmployeeById(3);

-- 77. Procedure with an output parameter
DELIMITER //
CREATE PROCEDURE GetEmployeeCount(OUT p_count INT)
BEGIN
 SELECT COUNT(*) INTO p_count FROM Employee;
END //
DELIMITER ;
CALL GetEmployeeCount(@total);
SELECT @total;





















