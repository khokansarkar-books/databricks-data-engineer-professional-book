-- Chapter 9: AI Functions and Data Quality
-- Section: Lab: classify the notes, quarantine the gaps > Part B: Quarantine work orders without equipment
-- Listing 10 of the chapter, as printed.

SELECT timestamp, details:flow_progress.data_quality.expectations
FROM event_log(TABLE(workspace.meridian.work_orders_clean))
WHERE event_type = 'flow_progress'
  AND details:flow_progress.data_quality IS NOT NULL
ORDER BY timestamp DESC;
