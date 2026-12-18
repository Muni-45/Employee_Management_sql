-- 1. INNER JOIN: Employees with matching departments
SELECT e.emp_name, d.dept_name
FROM emp e
INNER JOIN dept d
ON e.depart_id = d.dept_id;


-- 2. LEFT JOIN: All employees and their departments
SELECT e.emp_name, d.dept_name
FROM emp e
LEFT JOIN dept d
ON e.depart_id = d.dept_id;


-- 3. RIGHT JOIN: All departments and their employees
SELECT e.emp_name, d.dept_name
FROM emp e
RIGHT JOIN dept d
ON e.depart_id = d.dept_id;


-- 4. Employees who are not assigned to a department
SELECT e.ename
FROM emp e
LEFT JOIN dept d
ON e.depart_id = d.dept_id
WHERE d.dept_id IS NULL;


-- 5. Departments without employees
SELECT d.dept_name
FROM dept d
LEFT JOIN emp e
ON d.dept_id = e.depart_id
WHERE e.depart_id IS NULL;