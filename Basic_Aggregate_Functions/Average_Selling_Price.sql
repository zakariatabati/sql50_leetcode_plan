# Write your MySQL query statement below
SELECT 
Prices.product_id,
COALESCE(ROUND((SUM(price*units)/SUM(units)),2),0) as average_price
FROM Prices left join UnitsSold 
on Prices.product_id = UnitsSold.product_id 
and purchase_date between start_date and end_date
Group by product_id