--Analysis: Monthly Sales Performance 
--How do order volume,revenue and AOV change each month
SELECT 
  DATE_TRUNC(order_date, MONTH) AS order_month,
  COUNT(DISTINCT order_id) AS total_orders,
  ROUND(SUM(CAST(final_amount AS NUMERIC)),2) AS total_revenue,
  SAFE_DIVIDE(SUM(final_amount),COUNT(DISTINCT order_id)) AS average_order_value
FROM `new_project.orders`
GROUP by order_month
order by order_month ASC