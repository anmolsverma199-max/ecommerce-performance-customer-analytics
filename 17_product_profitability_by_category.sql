--Product profitability analysis by category
SELECT p.category,
 SUM(oi.quantity) AS total_products_sold,
 CAST(SUM(oi.item_revenue)AS NUMERIC) AS total_revenue,
 CAST(SUM(oi.profit)AS NUMERIC) AS total_profit,
 ROUND(SAFE_DIVIDE(SUM(oi.profit),SUM(oi.item_revenue))*100,2) AS profit_margin
FROM `new_project.products` p
JOIN `new_project.order_items` oi
ON p.product_id=oi.product_id
GROUP BY p.category
ORDER BY total_profit DESC