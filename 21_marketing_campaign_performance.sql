--Marketing campaign performance
SELECT campaign_name,
  channel,
  SUM(conversions) AS total_conversions,
  SUM(revenue_generated) AS total_revenue,
  SUM(campaign_cost) AS campaign_cost,
  ROUND(SAFE_DIVIDE(SUM(revenue_generated)-SUM(campaign_cost),SUM(campaign_cost))*100,2) AS calculated_roi
FROM `new_project.marketing_campaigns`
GROUP BY campaign_name,channel
ORDER BY calculated_roi DESC