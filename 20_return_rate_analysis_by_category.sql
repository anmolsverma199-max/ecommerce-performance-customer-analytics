--Return rate analysis by category
WITH category_sales AS(
  SELECT p.category,
   SUM(oi.quantity) AS total_units_sold,
  FROM `new_project.products` p
  JOIN `new_project.order_items` oi
  ON p.product_id=oi.product_id
  GROUP BY p.category),
category_returns AS(
  SELECT p.category,
   COUNT(r.return_id) AS total_returned_products,
   ROUND(SUM(r.refund_amount),2) AS total_refund_amount
  FROM `new_project.products` p
  JOIN new_project.returns r
  ON p.product_id=r.product_id
  GROUP BY p.category)
SELECT s.category,
  s.total_units_sold,
  COALESCE(r.total_returned_products,0) AS total_returned_products,
  ROUND(SAFE_DIVIDE(COALESCE(r.total_returned_products,0),s.total_units_sold)*100,2) AS return_rate_percentage,
  COALESCE(r.total_refund_amount,0) AS total_refund_amount
FROM category_sales s
LEFT JOIN category_returns r
ON s.category=r.category
ORDER BY return_rate_percentage DESC