**Task 3: Writing Basic SELECT Queries**

Objective: Extract data from one or more tables.

Tools used: pgAdmin.

Deliverables:SQL script with SELECT, WHERE, ORDER BY, LIMIT

Steps:

1)**Create Table for Employee. The query given below is used to create Employee table as well as to display the table using SELECT.**  

<div style="margin-left: 20px;">

CREATE TABLE Employee (

    emp_id INT PRIMARY KEY,

    emp_name VARCHAR(50),

    department VARCHAR(50),

    salary NUMERIC,

    joining_date DATE
);

SELECT * FROM Employee;

|   emp_id | emp_name | department   |   salary | joining_date |
|----------|----------|--------------|----------|--------------|
|        4 | Sneha    | Marketing    |    38000 | 2025-04-15   |
|        6 | Payal    | IT           |    52000 | 2024-03-11   |
|        7 | Pooja    | Finance      |    45000 | 2024-12-11   |
|        8 | Diksha   | HR           |    36000 | 2024-11-20   |
|        9 | Dipti    | Operations   |    47000 | 2024-07-13   |
|       10 | Richa    | Sales        |    39000 | 2024-09-15   |
|        2 | Sakshi   | IT           |    42000 | 2025-03-10   |
|        3 | Kiran    | IT           |   100000 | 2025-06-22   |
|        1 | Anu      | IT           |     NULL | NULL         |
|       12 | Anu      | Not Assigned |   200000 | 2024-06-12   |


</div>

2)**Select Specific Columns from Employee. The query given below is used to SELECT only emp_id and emp_name columns from the Employee table.**

<div style="margin-left: 20px;">

SELECT emp_id,emp_name FROM Employee;

| emp_id | emp_name |
|--------|----------|
| 4      | Sneha    |
| 6      | Payal    |
| 7      | Pooja    |
| 8      | Diksha   |
| 9      | Dipti    |
| 10     | Richa    |
| 2      | Sakshi   |
| 3      | Kiran    |
| 1      | Anu      |
| 12     | Anu      |

</div>

3)**Select Records Using AND Condition. The query given below is used to select employees from the IT department whose salary is 100000.**

<div style="margin-left: 20px;">

SELECT emp_id,department, salary

FROM Employee

WHERE department='IT' AND salary=100000;

| emp_id | department | salary  |
|--------|------------|---------|
| 3      | IT         | 100000  |

</div>

4)**Select Records Using BETWEEN. The query given below is used to select employees whose salary is between 10000 and 50000**.

<div style="margin-left: 20px;">

SELECT emp_id,emp_name, salary

FROM Employee

WHERE salary BETWEEN 10000 AND 50000;

| emp_id | emp_name | salary |
|--------|----------|--------|
| 4      | Sneha    | 38000  |
| 7      | Pooja    | 45000  |
| 8      | Diksha   | 36000  |
| 9      | Dipti    | 47000  |
| 10     | Richa    | 39000  |
| 2      | Sakshi   | 42000  |

</div>

5)**Select Records Using OR. The query given below is used to select employee details using the OR condition..**

<div style="margin-left: 20px;">

SELECT emp_id,emp_name, department

FROM Employee

WHERE department='HR' OR department='IT';

| emp_id | emp_name | Department |
|--------|----------|------------|
| 6      | Payal    | IT         |
| 8      | Diksha   | HR         |
| 2      | Sakshi   | IT         |
| 3      | Kiran    | IT         |
| 1      | Anu      | IT         |


SELECT emp_id,emp_name, salary

FROM Employee

WHERE salary=100000 OR emp_id=1;

| emp_id | emp_name | salary  |
|--------|----------|---------|
| 3      | Kiran    | 100000  |
| 1      | Anu      | NULL    |

</div>

6)**Select Records Using LIKE. The query given below is used to select employees whose names start with 'D'.**

<div style="margin-left: 20px;">

SELECT emp_id,emp_name

FROM Employee

WHERE emp_name LIKE 'D%';

| emp_id | emp_name |
|--------|----------|
| 8      | Diksha   |
| 9      | Dipti    |

</div>

7)**Sort Records Using ORDER BY. The query given below is used to display all employee details sorted by emp_id.**

<div style="margin-left: 20px;">

SELECT * FROM Employee ORDER BY emp_id;

| emp_id | emp_name | department   | salary   | joining_date |
|--------|----------|--------------|---------|--------------|
| 1      | Anu      | IT           | NULL    | NULL         |
| 2      | Sakshi   | IT           | 42000   | 2025-03-10   |
| 3      | Kiran    | IT           | 100000  | 2025-06-22   |
| 4      | Sneha    | Marketing    | 38000   | 2025-04-15   |
| 6      | Payal    | IT           | 52000   | 2024-03-11   |
| 7      | Pooja    | Finance      | 45000   | 2024-12-11   |
| 8      | Diksha   | HR           | 36000   | 2024-11-20   |
| 9      | Dipti    | Operations   | 47000   | 2024-07-13   |
| 10     | Richa    | Sales        | 39000   | 2024-09-15   |
| 12     | Anu      | Not Assigned | 200000  | 2024-06-12   |

</div>

8)**Sort Records by Salary Using ORDER BY. The query given below is used to display employees sorted by salary from highest to lowest.**

<div style="margin-left: 20px;">

SELECT emp_id,emp_name, salary

FROM Employee

ORDER BY salary DESC;

| emp_id | emp_name | salary  |
|--------|----------|---------|
| 1      | Anu      | NULL    |
| 12     | Anu      | 200000  |
| 3      | Kiran    | 100000  |
| 6      | Payal    | 52000   |
| 9      | Dipti    | 47000   |
| 7      | Pooja    | 45000   |
| 2      | Sakshi   | 42000   |
| 10     | Richa    | 39000   |
| 4      | Sneha    | 38000   |
| 8      | Diksha   | 36000   |

</div>

9)**Limit the Number of Records Using LIMIT. The query given below is used to display the top 5 highest salary employees.**

<div style="margin-left: 20px;">

SELECT emp_id, emp_name, department, salary

FROM Employee

ORDER BY salary DESC

LIMIT 5;

| emp_id | emp_name | Department    | salary  |
|--------|----------|---------------|---------|
| 1      | Anu      | IT            | NULL    |
| 12     | Anu      | Not Assigned  | 200000  |
| 3      | Kiran    | IT            | 100000  |
| 6      | Payal    | IT            | 52000   |
| 9      | Dipti    | Operations    | 47000   |

</div>

10)**Outcome:** 

<div style="margin-left: 20px;">

The third task is completed and the Task3.sql file is developed and uploaded to GitHub.

</div>