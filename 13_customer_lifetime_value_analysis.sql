--Customer lifetime value analysis
SELECT customer_id,
 COUNT(DISTINCT(order_id)) AS total_orders,
 ROUND(SUM(final_amount)) AS total_spent,
 ROUND(AVG(final_amount),2) AS average_order_value,
 MIN(order_date) AS first_order_date,
 MAX(order_date) AS last_order_date
FROM `new_project.orders`
GROUP BY customer_id
HAVING total_orders >=3
ORDER BY total_spent DESC