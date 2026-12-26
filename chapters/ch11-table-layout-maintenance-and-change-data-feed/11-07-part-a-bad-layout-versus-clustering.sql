-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Lab: fix the telemetry table, then follow the changes > Part A: Bad layout versus clustering
-- Listing 7 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.telemetry_partitioned
PARTITIONED BY (equipment_id) AS
SELECT DISTINCT event_id, equipment_id, temperature_c,
       CAST(event_time AS TIMESTAMP) AS event_time,
       to_date(event_time) AS event_date
FROM read_files('/Volumes/workspace/meridian/landing/telemetry', format => 'json');

DESCRIBE DETAIL workspace.meridian.telemetry_partitioned;
