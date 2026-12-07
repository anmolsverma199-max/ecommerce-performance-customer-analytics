--Customer reviews and product ratings
SELECT p.product_id,
 p.product_name,
 p.category,
 COUNT(cr.review_id) AS total_reviews,
 ROUND(AVG(cr.rating),2) AS avg_rating,
 COUNT(CASE WHEN cr.rating <3 THEN cr.review_id END) AS negative_reviews
FROM `new_project.products` p
JOIN `new_project.customer_reviews` cr
ON p.product_id=cr.product_id
GROUP BY p.product_id,
 p.product_name,
 p.category
HAVING  COUNT(cr.review_id)>=10
ORDER BY avg_rating