-- Chapter 12: Query Tuning and Caching
-- Section: Joins, shuffle, skew and spill > Join strategies
-- Listing 1 of the chapter, as printed.

SELECT /*+ BROADCAST(e) */ t.*, e.model
FROM telemetry t JOIN dim_equipment e USING (equipment_id);
