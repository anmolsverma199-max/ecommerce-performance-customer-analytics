--Monthly order cancellation analysis
SELECT DATE_TRUNC(order_date,MONTH) AS order_month,
 COUNT(DISTINCT(order_id)) AS total_orders,
 COUNT(CASE WHEN order_status = 'Cancelled'THEN order_id END) AS cancelled_orders,
 ROUND(SAFE_DIVIDE(COUNT(CASE WHEN order_status = 'Cancelled'THEN order_id END),COUNT(DISTINCT(order_id)))*100,2) AS cancellation_rate_percentage,
 CAST(SUM(CASE WHEN order_status = 'Cancelled' THEN final_amount END)AS NUMERIC) AS cancelled_order_value
 FROM `new_project.orders`
 GROUP BY DATE_TRUNC(order_date,MONTH)
 ORDER BY cancellation_rate_percentage DESC