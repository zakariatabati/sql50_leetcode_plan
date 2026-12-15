SELECT 
    ROUND(
        SUM(CASE
            WHEN order_date = customer_pref_delivery_date THEN 1
            ELSE 0
        END)*100 / COUNT(*),
        2
    )  AS immediate_percentage
FROM Delivery
INNER JOIN (
    SELECT
        customer_id,
        MIN(order_date) AS first_date
    FROM Delivery
    GROUP BY customer_id
) AS FIRST_ORDER
ON Delivery.customer_id = FIRST_ORDER.customer_id
AND Delivery.order_date = FIRST_ORDER.first_date;