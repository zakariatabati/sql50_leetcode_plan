# Write your MySQL query statement below
SELECT person_name 
FROM Queue q1
WHERE
(select SUM(weight) from Queue q2 where q2.turn <= q1.turn ) <= 1000
ORDER BY turn DESC
LIMIT 1;