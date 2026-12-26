-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Lab: fix the telemetry table, then follow the changes > Part B: Deletion vectors and Change Data Feed
-- Listing 13 of the chapter, as printed.

SELECT _change_type, count(*) AS changes
FROM table_changes('workspace.meridian.work_orders_cdf', v)
GROUP BY _change_type ORDER BY _change_type;
