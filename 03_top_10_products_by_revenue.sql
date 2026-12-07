-- Top 10 products by revenue
SELECT p.product_id,
p.product_name,
p.category,
SUM(oi.quantity) AS total_quantity_sold,
CAST(SUM(oi.item_revenue)AS NUMERIC) AS total_revenue,
SUM(oi.profit) AS total_profit
FROM `new_project.products` p
JOIN `new_project.order_items` oi
ON p.product_id=oi.product_id
GROUP BY p.product_id,p.product_name,p.category
ORDER BY total_revenue DESC
LIMIT 10