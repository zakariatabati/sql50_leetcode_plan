# Write your MySQL query statement below
SELECT 
contest_id ,
ROUND(COUNT(*)*100 / (SELECT COUNT(*) FROM Users),2) as percentage 
FROM 
Users left join Register using (user_id)
Group by contest_id
Having contest_id is not null
ORDER by percentage desc , contest_id 