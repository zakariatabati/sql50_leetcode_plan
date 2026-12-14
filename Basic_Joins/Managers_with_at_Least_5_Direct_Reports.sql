# Write your MySQL query statement below
SELECT 
E.name 
FROM Employee M LEFT JOIN Employee E
ON M.managerId = E.id
GROUP BY  M.managerId
HAVING COUNT(E.id) >= 5