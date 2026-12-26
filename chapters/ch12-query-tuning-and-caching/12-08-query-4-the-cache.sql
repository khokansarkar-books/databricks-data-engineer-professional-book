-- Chapter 12: Query Tuning and Caching
-- Section: Lab: four slow queries > Query 4: The cache
-- Listing 8 of the chapter, as printed.

SELECT statement_text, total_duration_ms, read_io_cache_percent, from_result_cache
FROM system.query.history
WHERE statement_text LIKE '%telemetry_clustered%event_date%'
  AND statement_text NOT LIKE '%system.query.history%'
ORDER BY start_time DESC LIMIT 3;
