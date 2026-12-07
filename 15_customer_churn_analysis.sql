--Customer churn analysis
WITH new_table AS (
  SELECT customer_id,
 COUNT(DISTINCT(order_id)) AS total_orders,
 SUM(final_amount) AS total_spent,
 MAX(order_date) AS last_order_date
FROM `new_project.orders`
GROUP BY customer_id),
lag_table AS(
  SELECT customer_id,
  total_orders,
  total_spent,
  last_order_date,
  DATE_DIFF(CURRENT_DATE(),DATE(last_order_date),DAY) AS days_since_last_order
FROM new_table)
SELECT customer_id,
 total_orders,
 total_spent,
 last_order_date,
 days_since_last_order,
 CASE WHEN days_since_last_order > 90 THEN 'Churned'
      WHEN days_since_last_order > 30 THEN 'At risk'
      ELSE 'Active' 
      END AS customer_status
FROM lag_table
ORDER BY days_since_last_order DESC