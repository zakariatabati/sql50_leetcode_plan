# Write your MySQL query statement below
SELECT 
product_name,
SUM(unit) AS unit
FROM Products INNER JOIN ORDERS
USING (product_id)
WHERE order_date >= '2020-02-01'
AND order_date < '2020-03-01'
GROUP BY product_id
HAVING SUM(unit) >=100

