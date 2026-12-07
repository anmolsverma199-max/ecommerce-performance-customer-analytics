--Product return rate analysis
WITH new_table AS (SELECT p.product_id,
 p.product_name,
 COUNT(DISTINCT(oi.order_id)) AS total_orders
FROM `new_project.products` p
JOIN `new_project.order_items` oi
ON p.product_id=oi.product_id
GROUP BY p.product_id,p.product_name),
returns_table AS(SELECT product_id,
 COUNT(DISTINCT(order_id)) AS returned_orders
FROM `new_project.returns`
GROUP BY product_id)
SELECT n.product_id,
 n.product_name,
 n.total_orders,
 COALESCE(r.returned_orders,0) AS returned_orders,
 ROUND(SAFE_DIVIDE(COALESCE(r.returned_orders,0),n.total_orders)*100,2) AS return_rate_percentage
FROM new_table n
LEFT JOIN returns_table r
ON n.product_id = r.product_id
WHERE n.total_orders >=1
ORDER BY return_rate_percentage DESC