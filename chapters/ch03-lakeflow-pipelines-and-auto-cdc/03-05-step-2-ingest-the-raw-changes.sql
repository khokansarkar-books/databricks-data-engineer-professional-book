-- Chapter 3: Lakeflow Pipelines and AUTO CDC
-- Section: Lab: bronze to gold for Meridian work orders > Step 2: Ingest the raw changes
-- Listing 5 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE work_orders_bronze
COMMENT 'Raw work order changes, as captured from PostgreSQL'
AS SELECT order_id, equipment_id, status, technician_id, op, seq, changed_at
FROM STREAM read_files(
  '/Volumes/workspace/meridian/landing/work_orders_cdc',
  format => 'json');
