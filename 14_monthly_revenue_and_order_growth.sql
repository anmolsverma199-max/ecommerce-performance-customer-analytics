--Monthly revenue and order growth
WITH new_table AS(
SELECT DATE_TRUNC(order_date,MONTH) AS order_month,
 COUNT(DISTINCT(order_id)) AS total_orders,
 CAST(SUM(final_amount)AS NUMERIC) AS total_revenue,
FROM `new_project.orders`
GROUP BY DATE_TRUNC(order_date,MONTH)),
lag_table AS(
  SELECT order_month,
  total_orders,
  total_revenue,
  LAG(total_revenue) OVER(ORDER BY order_month) AS previous_month_revenue
FROM new_table)
SELECT order_month,
 total_orders,
 total_revenue,
 previous_month_revenue,
 ROUND(SAFE_DIVIDE(total_revenue-previous_month_revenue,previous_month_revenue)*100,2) AS revenue_growth_percentage
FROM lag_table