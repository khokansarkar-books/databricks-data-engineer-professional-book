-- Chapter 15: Monitoring and Alerting
-- Section: Lab: wire Meridian's signals to a person > Part D: a SQL alert on a business metric
-- Listing 12 of the chapter, as printed.

SELECT min(ftfr_pct) AS lowest_ftfr
FROM (
  SELECT c.region,
         round(100 * avg(f.first_time_fix), 1) AS ftfr_pct
  FROM workspace.meridian.fact_work_order f
  JOIN workspace.meridian.dim_customer c USING (customer_id)
  GROUP BY c.region
);
