-- Chapter 4: Stateful Streaming and Exactly-Once Recovery
-- Section: Lab: deduplicate, count and recover > Step 3: Run, deliver the rest, run again
-- Listing 8 of the chapter, as printed.

SELECT count(*) AS rows, count(DISTINCT event_id) AS events
FROM workspace.meridian.telemetry_clean_main;

SELECT count(*) AS windows, sum(readings) AS readings
FROM workspace.meridian.telemetry_hourly_main;
