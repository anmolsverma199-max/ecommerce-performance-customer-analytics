-- repeat customer analysis
SELECT customer_id,
  COUNT(DISTINCT(order_id)) AS total_orders,
  SUM(final_amount) AS total_spent,
  AVG(final_amount) AS average_order_value
FROM `new_project.orders`
GROUP BY customer_id
HAVING COUNT(DISTINCT(order_id)) >=2
ORDER BY total_spent DESC