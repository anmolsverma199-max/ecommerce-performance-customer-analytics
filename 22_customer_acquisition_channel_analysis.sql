-- Customer acquisition channel analysis
SELECT acquisition_channel,
  COUNT(DISTINCT(customer_id)) AS total_customers,
  CAST(SUM(total_spend)AS NUMERIC) AS total_revenue,
  ROUND(AVG(total_spend),2) AS avg_customer_spend,
  ROUND(AVG(total_orders),2) AS avg_orders_per_customer
FROM `new_project.customers`
GROUP BY acquisition_channel
ORDER BY total_revenue DESC