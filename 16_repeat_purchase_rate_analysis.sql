--Repeat purchase rate analysis
WITH new_table AS(
  SELECT customer_id,
 COUNT(DISTINCT(order_id)) AS total_orders
FROM `new_project.orders`
GROUP BY customer_id)
SELECT COUNT(*) AS total_customers,
 COUNTIF(total_orders >1) AS repeat_orders,
 COUNTIF(total_orders =1) AS one_time_customers,
 ROUND(SAFE_DIVIDE(COUNTIF(total_orders >1),COUNT(*))*100,2) AS repeat_purchase_rate_percentage
 FROM  new_table