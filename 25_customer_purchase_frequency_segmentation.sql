--Customer purchase frequency segmentation
WITH new_table AS(
  SELECT customer_id,
    COUNT(DISTINCT(order_id)) AS total_orders,
    ROUND(CAST(SUM(final_amount)AS NUMERIC),2) AS total_revenue,
  FROM `new_project.orders`
  GROUP BY customer_id
  ),
segments AS (
  SELECT customer_id,
  total_orders,
  total_revenue,
  CASE WHEN total_orders > 5 THEN 'frequent'
       WHEN total_orders > 1 THEN 'occasional'
       ELSE 'one-time'
  END AS purchase_frequency
  FROM new_table
)
SELECT purchase_frequency,
  COUNT(*) AS total_customers,
  SUM(total_revenue) AS total_revenue,
  ROUND(AVG(total_revenue),2) AS ang_revenue_per_customer
FROM segments
GROUP BY purchase_frequency
ORDER BY total_revenue DESC