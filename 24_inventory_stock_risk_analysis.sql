--Inventory stock risk analysis
SELECT p.product_id,
  p.product_name,
  p.category,
  p.stock_quantity,
  SUM(oi.quantity) AS total_quantity_sold,
  ROUND(CAST(SUM(oi.item_revenue)AS NUMERIC),2) AS total_revenue,
  ROUND(SUM(oi.profit),2) AS total_profit,
  CASE WHEN p.stock_quantity >50 THEN 'healthy stock'
       WHEN p.stock_quantity >=20 THEN 'medium stock'
       ELSE 'low stock'
  END AS stock_status
FROM `new_project.products` p
JOIN `new_project.order_items` oi
ON p.product_id = oi.product_id
GROUP BY  p.product_id,
  p.product_name,
  p.category,
  p.stock_quantity
ORDER BY p.stock_quantity 