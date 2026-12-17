# Write your MySQL query statement below
SELECT  DISTINCT num AS ConsecutiveNums 
FROM Logs C 
WHERE 
num  = (SELECT num  FROM Logs WHERE id = C.id +1 )
AND 
num  = (SELECT num  FROM Logs WHERE id = C.id +2 )