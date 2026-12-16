# Write your MySQL query statement below
SELECT Sales.product_id,first_year,quantity,price 
FROM Sales INNER JOIN 
(
    SELECT product_id,MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
) AS FIRST_YEAR
on FIRST_YEAR.product_id = Sales.product_id
WHERE year = first_year