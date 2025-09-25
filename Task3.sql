CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary NUMERIC,
    joining_date DATE
);

SELECT * FROM Employee;

SELECT emp_id,emp_name FROM Employee;

SELECT emp_id,department, salary
FROM Employee
WHERE department='IT' AND salary=100000;

SELECT emp_id,emp_name, salary
FROM Employee
WHERE salary BETWEEN 10000 AND 50000;

SELECT emp_id,emp_name, department
FROM Employee
WHERE department='HR' OR department='IT';

SELECT emp_id,emp_name, salary
FROM Employee
WHERE salary=100000 OR emp_id=1;

SELECT emp_id,emp_name
FROM Employee
WHERE emp_name LIKE 'D%';

SELECT * FROM Employee ORDER BY emp_id;

SELECT emp_id,emp_name, salary
FROM Employee
ORDER BY salary DESC;

SELECT emp_id, emp_name, department, salary
FROM Employee
ORDER BY salary DESC
LIMIT 5;


