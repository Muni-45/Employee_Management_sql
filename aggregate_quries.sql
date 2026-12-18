-- 1. Count total employees
SELECT COUNT(*) AS total_employees
FROM emp;


-- 2. Find the highest salary
SELECT MAX(salary) AS highest_salary
FROM emp;


-- 3. Find the lowest salary
SELECT MIN(salary) AS lowest_salary
FROM emp;


-- 4. Calculate average salary
SELECT AVG(salary) AS average_salary
FROM emp;


-- 5. Calculate total salary
SELECT SUM(salary) AS total_salary
FROM emp;


-- 6. Count employees in each department
SELECT depart_id, COUNT(*) AS employee_count
FROM emp
GROUP BY depart_id;


-- 7. Calculate average salary in each department
SELECT depart_id, AVG(salary) AS average_salary
FROM emp
GROUP BY depart_id;


-- 8. Departments having more than 3 employees
SELECT depart_id, COUNT(*) AS employee_count
FROM emp
GROUP BY depart_id
HAVING COUNT(*) > 3;


-- 9. Departments with average salary greater than 2500
SELECT depart_id, AVG(salary) AS average_salary
FROM emp
GROUP BY depart_id
HAVING AVG(salary) > 2500;