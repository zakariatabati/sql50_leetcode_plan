# Write your MySQL query statement below
SELECT 
    ROUND(
        COUNT(Activity.player_id) /
        (SELECT COUNT(DISTINCT player_id) FROM Activity),
        2
    ) AS fraction
FROM Activity
INNER JOIN (
    SELECT 
        player_id,
        MIN(event_date) AS first_login
    FROM Activity
    GROUP BY player_id
) AS FIRST_LOGIN
    ON FIRST_LOGIN.player_id = Activity.player_id
WHERE Activity.event_date = DATE_ADD(first_login, INTERVAL 1 DAY);