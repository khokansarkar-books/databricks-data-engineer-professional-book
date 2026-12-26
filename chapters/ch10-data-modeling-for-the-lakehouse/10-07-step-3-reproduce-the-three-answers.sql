-- Chapter 10: Data Modeling for the Lakehouse
-- Section: Lab: a star schema and one first-time fix rate > Step 3: Reproduce the three answers
-- Listing 7 of the chapter, as printed.

-- Finance: the true rate
SELECT round(100 * sum(first_time_fix) / count(*), 1) AS true_rate
FROM workspace.meridian.fact_work_order;

-- Operations dashboard: average of regional rates
SELECT round(100 * avg(rate), 1) AS avg_of_regions FROM (
  SELECT c.region, avg(f.first_time_fix) AS rate
  FROM workspace.meridian.fact_work_order f
  JOIN workspace.meridian.dim_customer c USING (customer_id)
  GROUP BY c.region);

-- Board report: average of daily rates
SELECT round(100 * avg(rate), 1) AS avg_of_days FROM (
  SELECT completed_date, avg(first_time_fix) AS rate
  FROM workspace.meridian.fact_work_order
  GROUP BY completed_date);
