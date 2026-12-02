# Write your MySQL query statement below
SELECT project_id ,round(AVG(experience_years),2) as average_years FROM 
Project left join Employee using (employee_id)
Group By project_id