-- Monthly revenue growth 
WITH new_table AS(SELECT DATE_TRUNC(order_date,month) AS order_month,
 CAST(SUM(final_amount)AS NUMERIC) AS total_revenue
FROM `new_project.orders`
GROUP BY DATE_TRUNC(order_date,month)),
lag_table AS(SELECT order_month,
  total_revenue,
  LAG(total_revenue) OVER(ORDER BY order_month) AS previous_month_revenue
FROM new_table)
SELECT order_month,
 total_revenue,
 previous_month_revenue,
 ROUND(SAFE_DIVIDE(total_revenue-previous_month_revenue,previous_month_revenue)*100,2) AS month_on_month_growth
 FROM lag_table