-- Chapter 15: Monitoring and Alerting
-- Section: Lab: wire Meridian's signals to a person > Part A: job health from system tables
-- Listing 11 of the chapter, as printed.

-- Runs and outcomes for your jobs, last 7 days
SELECT job_id,
       count(DISTINCT run_id) AS runs,
       count(DISTINCT CASE WHEN result_state = 'FAILED' THEN run_id END) AS failed
FROM system.lakeflow.job_run_timeline
WHERE period_start_time > current_timestamp() - INTERVAL 7 DAYS
GROUP BY job_id;
