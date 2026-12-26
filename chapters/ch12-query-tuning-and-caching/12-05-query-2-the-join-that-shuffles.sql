-- Chapter 12: Query Tuning and Caching
-- Section: Lab: four slow queries > Query 2: The join that shuffles
-- Listing 5 of the chapter, as printed.

SET spark.sql.autoBroadcastJoinThreshold = -1;

SELECT e.model, count(*) AS readings
FROM workspace.meridian.telemetry_clustered t
JOIN workspace.meridian.dim_equipment e USING (equipment_id)
GROUP BY e.model;
