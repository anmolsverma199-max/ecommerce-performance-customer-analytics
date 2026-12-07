--Customer ranking by spending
WITH new_table AS(SELECT customer_id,
  ROUND(SUM(final_amount),2) AS total_spent,
  DENSE_RANK() OVER(ORDER BY SUM(final_amount) DESC) AS spending_rank
FROM `new_project.orders`
GROUP BY customer_id)
SELECT *
FROM new_table
WHERE spending_rank <=10