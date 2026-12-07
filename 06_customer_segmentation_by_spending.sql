-- Customer segmentation by spending
WITH new_table AS(
SELECT customer_id,
  COUNT(DISTINCT(order_id)) AS total_orders,
  ROUND(SUM(final_amount),2) AS total_spent
FROM `new_project.orders`
GROUP BY customer_id)
SELECT customer_id,
  total_orders,
  total_spent,
  CASE WHEN total_spent > 10000 THEN 'high spender'
       WHEN total_spent > 5000 THEN 'medium spender'
       ELSE 'low spender'
  END AS spending_segment
FROM new_table
ORDER BY total_spent DESC     