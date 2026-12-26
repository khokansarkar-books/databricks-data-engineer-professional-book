-- Chapter 15: Monitoring and Alerting
-- Section: System tables > Three things that trip people up
-- Listing 3 of the chapter, as printed.

SELECT u.usage_metadata.job_id,
       sum(u.usage_quantity * p.pricing.default) AS list_cost
FROM system.billing.usage u
JOIN system.billing.list_prices p
  ON u.cloud = p.cloud AND u.sku_name = p.sku_name
 AND u.usage_start_time >= p.price_start_time
 AND (u.usage_end_time <= p.price_end_time OR p.price_end_time IS NULL)
WHERE u.usage_metadata.job_id IS NOT NULL
  AND u.usage_date >= current_date() - 30
GROUP BY 1
ORDER BY list_cost DESC;
