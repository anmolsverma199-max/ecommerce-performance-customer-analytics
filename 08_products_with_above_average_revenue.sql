-- Products with above average revenue
WITH new_table AS(SELECT p.product_id,
 p.product_name,
 ROUND(CAST(SUM(oi.item_revenue)AS NUMERIC),2) AS total_revenue
FROM `project-6050c73b-b10c-4c73-987.new_project.products` p
JOIN `new_project.order_items` oi
ON p.product_id = oi.product_id
GROUP BY p.product_id,p.product_name),
average_revenue AS(SELECT AVG(total_revenue) AS avg_product_revenue
FROM new_table)
SELECT product_id,
 product_name,
 total_revenue
FROM new_table
WHERE total_revenue >
(SELECT avg_product_revenue 
FROM average_revenue)
ORDER BY total_revenue DESC