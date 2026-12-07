--Customer_loyalty_tier_performance
SELECT loyalty_tier,
  COUNT(DISTINCT(customer_id)) AS total_customers,
  SUM(total_orders) AS total_orders,
  ROUND(CAST(SUM(total_spend)AS NUMERIC),2) AS total_revenue,
  ROUND(AVG(total_spend),2) AS average_customer_spend,
  ROUND(AVG(total_orders),2) AS average_orders_per_customer,
  COUNTIF(total_orders >= 2) AS repeat_customers,
  ROUND(SAFE_DIVIDE(COUNTIF(total_orders >= 2),COUNT(DISTINCT(customer_id)))*100,2) AS repeat_customer_percentage
FROM `new_project.customers`
GROUP BY loyalty_tier
ORDER BY total_revenue DESC