CREATE TABLE Employee (
    emp_id SERIAL PRIMARY KEY,
    NAME VARCHAR(50),
    department VARCHAR(30),
    salary NUMERIC(10,2),
    city VARCHAR(50)
);

INSERT INTO Employee (NAME, department, salary, city) VALUES
('Anjali', 'HR', 35000, 'Kochi'),
('Rahul', 'IT', 50000, 'Trivandrum'),
('Meera', 'Finance', 45000, 'Kollam'),
('Anu', 'IT', 55000, 'Kochi'),
('Minha', 'HR', 38000, 'Kottayam');

--subquery 
SELECT NAME, salary FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);

SELECT NAME, department FROM Employee
WHERE department IN (
    SELECT department FROM Employee WHERE city = 'Kochi'
);

SELECT e1.name, e1.department, e1.salary
FROM Employee e1
WHERE EXISTS (
    SELECT 1
    FROM Employee e2
    WHERE e2.department = e1.department
    AND e2.salary < e1.salary
);
