-- Chapter 15: Monitoring and Alerting
-- Section: System tables > Three things that trip people up
-- Listing 2 of the chapter, as printed.

SELECT job_id, count(DISTINCT run_id) AS failed_runs
FROM system.lakeflow.job_run_timeline
WHERE result_state = 'FAILED'
  AND period_start_time > current_timestamp() - INTERVAL 7 DAYS
GROUP BY job_id
ORDER BY failed_runs DESC;
