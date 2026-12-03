# Write your MySQL query statement below
select activity_date as day , count(DISTINCT user_id) as active_users from Activity 
group by activity_date
HAVING activity_date >='2019-06-28 AND' AND activity_date <= '2019-07-27'