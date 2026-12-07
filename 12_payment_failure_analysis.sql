--Payment failure analysis
SELECT payment_method,
 COUNT(DISTINCT(payment_id)) AS total_payments,
 COUNT(CASE WHEN payment_status ='Failed' THEN payment_id END) AS failed_payments,
 ROUND(SAFE_DIVIDE(COUNT(CASE WHEN payment_status ='Failed' THEN payment_id END),COUNT(DISTINCT(payment_id)))*100) AS payment_failure_rate,
 CAST(SUM(amount_paid)AS NUMERIC) AS total_amount_paid,
 SUM(transaction_fee) AS total_transaction_fees
FROM `new_project.payments`
GROUP BY payment_method
ORDER BY payment_failure_rate DESC