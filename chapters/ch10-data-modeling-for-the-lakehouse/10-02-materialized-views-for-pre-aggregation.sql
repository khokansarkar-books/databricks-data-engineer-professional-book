-- Chapter 10: Data Modeling for the Lakehouse
-- Section: Materialized views for pre-aggregation
-- Listing 2 of the chapter, as printed.

CREATE OR REPLACE MATERIALIZED VIEW workspace.meridian.orders_by_region_month
SCHEDULE EVERY 1 HOUR
AS SELECT c.region,
          date_trunc('MONTH', f.completed_date) AS month,
          count(*)              AS orders,
          sum(f.first_time_fix) AS first_time_fixes
   FROM workspace.meridian.fact_work_order f
   JOIN workspace.meridian.dim_customer c USING (customer_id)
   GROUP BY ALL;
