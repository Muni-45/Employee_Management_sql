-- 1. Find employees earning more than the average salary
SELECT *
FROM emp
WHERE salary > (SELECT AVG(salary) FROM emp);


-- 2. Find the employee with the highest salary
SELECT *
FROM emp
WHERE salary = (SELECT MAX(salary) FROM emp);


-- 3. Find employees working in the SALES department
SELECT *
FROM emp
WHERE depart_id = (
    SELECT dept_id
    FROM dept
    WHERE dept_name = 'Sales'
);


-- 4. Find employees earning more than employee 'SMITH'
SELECT *
FROM emp
WHERE salary > (
    SELECT salary
    FROM emp
    WHERE emp_name = 'Dhanush'
);


-- 5. Find departments that have at least one employee
SELECT *
FROM dept
WHERE dept_id IN (
    SELECT depart_id
    FROM emp
);


-- 6. Find departments that currently have no employees
SELECT *
FROM dept
WHERE deptno NOT IN (
    SELECT deptno
    FROM emp
    WHERE deptno IS NOT NULL
);


-- 7. Find the second-highest salary
SELECT MAX(salary) AS second_highest_salary
FROM emp
WHERE salary < (
    SELECT MAX(salary)
    FROM emp
);