-- Customer retention analysis
WITH monthly_customers AS(
SELECT DISTINCT(customer_id),
  DATE_TRUNC(order_date,MONTH) AS order_month,
FROM `new_project.orders`),
monthly_counts AS (
SELECT order_month,
  COUNT(DISTINCT(customer_id)) AS customers_this_month
FROM monthly_customers
GROUP BY order_month),
retained_customers AS(
SELECT m1.order_month,
 COUNT(DISTINCT(m1.customer_id)) AS customers_returned_next_month
FROM monthly_customers m1
JOIN monthly_customers m2
ON m1.customer_id = m2.customer_id
AND m2.order_month = DATE_ADD(m1.order_month,INTERVAL 1 MONTH)
GROUP BY m1.order_month)
SELECT mc.order_month,
 mc.customers_this_month,
 COALESCE(rc.customers_returned_next_month,0) AS customers_returned_next_month,
 ROUND(SAFE_DIVIDE(COALESCE(rc.customers_returned_next_month,0), mc.customers_this_month)*100,2) AS next_month_retention_percentage
 FROM monthly_counts mc
 LEFT JOIN retained_customers rc
 ON mc.order_month =rc.order_month
 ORDER BY mc.order_month