-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Lab: fix the telemetry table, then follow the changes > Part A: Bad layout versus clustering
-- Listing 10 of the chapter, as printed.

ALTER TABLE workspace.meridian.telemetry_partitioned
REPLACE PARTITIONED BY WITH CLUSTER BY (equipment_id, event_date);
