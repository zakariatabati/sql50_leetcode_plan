# Write your MySQL query statement below
SELECT employee_id,department_id
FROM EMPLOYEE 
WHERE employee_id
IN (
    SELECT employee_id
    FROM EMPLOYEE
    GROUP BY  employee_id
    HAVING count(*) = 1
)
OR
primary_flag = 'Y'