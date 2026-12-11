# Write your MySQL query statement below
DELETE FROM Person
WHERE id IN (
    SELECT id
    FROM (
        SELECT P.id
        FROM Person P
        WHERE EXISTS (
            SELECT 1
            FROM Person S
            WHERE P.email = S.email
              AND P.id > S.id
        )
    ) AS duplicates
);
