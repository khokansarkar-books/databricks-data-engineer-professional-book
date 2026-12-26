-- Chapter 15: Monitoring and Alerting
-- Section: Pipeline event logs > Expectation results
-- Listing 9 of the chapter, as printed.

-- Errors in the latest update
SELECT timestamp, origin.flow_name, error
FROM event_log('<pipeline-id>')
WHERE level = 'ERROR'
ORDER BY timestamp DESC;

-- Rows written per flow
SELECT origin.flow_name, sum(details:flow_progress.metrics.num_output_rows::bigint) AS rows
FROM event_log('<pipeline-id>')
WHERE event_type = 'flow_progress'
GROUP BY ALL;
