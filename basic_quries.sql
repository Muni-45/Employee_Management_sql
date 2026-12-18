-- 1. Display all employees
SELECT * FROM emp;

-- 2. Display all departments
SELECT * FROM dept;

-- 3. Display employee names
SELECT emp_name FROM emp;

-- 4. Display employees in ascending order of salary
SELECT * FROM emp
ORDER BY salary ASC;

-- 5. Find employees earning more than 3000
SELECT *
FROM emp
WHERE salary > 3000;