--Sales and Profitability by category
SELECT p.category,
  SUM(oi.quantity) AS total_quantity_sold,
  CAST(SUM(oi.item_revenue)AS NUMERIC) AS total_revenue,
  CAST(SUM(oi.profit)AS NUMERIC) AS total_profit,
  ROUND(SAFE_DIVIDE(SUM(oi.profit),SUM(oi.item_revenue))*100,2) AS profit_margin_percentage
FROM `new_project.order_items`oi
JOIN `new_project.products`p
ON oi.product_id=p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC