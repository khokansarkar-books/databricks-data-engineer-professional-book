-- Chapter 10: Data Modeling for the Lakehouse
-- Section: Lab: a star schema and one first-time fix rate > Step 2: Build the fact table
-- Listing 6 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.fact_work_order
CLUSTER BY (completed_date) AS
SELECT w.order_id,
       w.equipment_id,
       e.customer_id,
       to_date(w.changed_at) AS completed_date,
       CASE WHEN variant_get(n.note, '$.follow_up', 'string') IS NULL THEN 1 ELSE 0 END
         AS first_time_fix
FROM read_files('/Volumes/workspace/meridian/landing/work_orders_cdc', format => 'json') w
JOIN workspace.meridian.dim_equipment e USING (equipment_id)
JOIN workspace.meridian.tech_notes n USING (order_id)
WHERE w.status = 'completed';
