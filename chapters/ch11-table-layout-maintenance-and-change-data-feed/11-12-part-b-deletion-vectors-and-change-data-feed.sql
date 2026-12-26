-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Lab: fix the telemetry table, then follow the changes > Part B: Deletion vectors and Change Data Feed
-- Listing 12 of the chapter, as printed.

MERGE INTO workspace.meridian.work_orders_cdf t
USING (SELECT order_id FROM workspace.meridian.work_orders_cdf WHERE order_id % 100 = 0) u
ON t.order_id = u.order_id
WHEN MATCHED THEN UPDATE SET status = 'completed';

DELETE FROM workspace.meridian.work_orders_cdf WHERE order_id = 7;

DESCRIBE HISTORY workspace.meridian.work_orders_cdf;
