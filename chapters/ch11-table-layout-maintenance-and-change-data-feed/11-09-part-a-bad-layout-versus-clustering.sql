-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Lab: fix the telemetry table, then follow the changes > Part A: Bad layout versus clustering
-- Listing 9 of the chapter, as printed.

SELECT avg(temperature_c)
FROM workspace.meridian.telemetry_clustered
WHERE equipment_id = 41 AND event_date = '2026-11-10';
