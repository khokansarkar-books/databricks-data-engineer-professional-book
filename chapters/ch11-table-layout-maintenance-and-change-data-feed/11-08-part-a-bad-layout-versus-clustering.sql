-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Lab: fix the telemetry table, then follow the changes > Part A: Bad layout versus clustering
-- Listing 8 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.telemetry_clustered
CLUSTER BY (equipment_id, event_date) AS
SELECT * FROM workspace.meridian.telemetry_partitioned;

OPTIMIZE workspace.meridian.telemetry_clustered;
DESCRIBE DETAIL workspace.meridian.telemetry_clustered;
