-- Chapter 12: Query Tuning and Caching
-- Section: Lab: four slow queries > Query 3: The skewed key
-- Listing 7 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.telemetry_skewed AS
SELECT event_id,
       CASE WHEN event_id % 2 = 0 THEN 1 ELSE equipment_id END AS equipment_id,
       temperature_c, event_time
FROM workspace.meridian.telemetry_clustered;

SELECT equipment_id, count(*) FROM workspace.meridian.telemetry_skewed
GROUP BY equipment_id ORDER BY 2 DESC LIMIT 3;
