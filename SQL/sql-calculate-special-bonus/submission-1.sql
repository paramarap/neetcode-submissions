-- Write your query below
SELECT
employee_id,
CASE
    WHEN employee_id % 2 = 1 AND LEFT(name, 1) != 'M' THEN COALESCE(salary, 0) 
    ELSE 0
END AS bonus
FROM employees
ORDER BY employee_id