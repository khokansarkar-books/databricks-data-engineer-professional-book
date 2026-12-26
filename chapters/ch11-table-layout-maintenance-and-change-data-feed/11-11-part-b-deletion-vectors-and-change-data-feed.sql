-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Lab: fix the telemetry table, then follow the changes > Part B: Deletion vectors and Change Data Feed
-- Listing 11 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.work_orders_cdf
TBLPROPERTIES (delta.enableChangeDataFeed = true,
               delta.enableDeletionVectors = true) AS
SELECT order_id, equipment_id, status
FROM (SELECT *, row_number() OVER (PARTITION BY order_id ORDER BY seq) AS rn
      FROM read_files('/Volumes/workspace/meridian/landing/work_orders_cdc', format => 'json'))
WHERE rn = 1;

DESCRIBE HISTORY workspace.meridian.work_orders_cdf;
