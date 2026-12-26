-- Chapter 12: Query Tuning and Caching
-- Section: Lab: four slow queries > Query 1: The filter that skips nothing
-- Listing 3 of the chapter, as printed.

SELECT avg(temperature_c)
FROM workspace.meridian.telemetry_clustered
WHERE year(event_time) = 2026 AND month(event_time) = 11 AND day(event_time) = 10;
