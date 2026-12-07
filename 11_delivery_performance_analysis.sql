--Delivery performance analysis
SELECT shipping_method,
 COUNT(DISTINCT(shipment_id)) AS total_shipments,
 COUNT(DISTINCT(CASE WHEN delayed_flag = 1 THEN shipment_id END)) AS delayed_shipments,
 ROUND(SAFE_DIVIDE( COUNT(DISTINCT(CASE WHEN delayed_flag = 1 THEN shipment_id END)), COUNT(DISTINCT(shipment_id)))*100,2) AS delay_rate_percentage,
 ROUND(AVG(delivery_days),2) AS avg_delivery_days
FROM `new_project.shipments`
GROUP BY shipping_method
ORDER BY delay_rate_percentage DESC