# Write your MySQL query statement below
SELECT
    p.product_id,
    COALESCE(p2.new_price, 10) AS price
FROM (
    SELECT DISTINCT product_id
    FROM Products
) p
LEFT JOIN (
    SELECT product_id, MAX(change_date) AS latest_date
    FROM Products
    WHERE change_date <= '2019-08-16'
    GROUP BY product_id
) latest
    ON p.product_id = latest.product_id
LEFT JOIN Products p2
    ON latest.product_id = p2.product_id
    AND latest.latest_date = p2.change_date;