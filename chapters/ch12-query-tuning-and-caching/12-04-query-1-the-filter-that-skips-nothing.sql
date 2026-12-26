-- Chapter 12: Query Tuning and Caching
-- Section: Lab: four slow queries > Query 1: The filter that skips nothing
-- Listing 4 of the chapter, as printed.

SELECT avg(temperature_c)
FROM workspace.meridian.telemetry_clustered
WHERE event_date = '2026-11-10';
