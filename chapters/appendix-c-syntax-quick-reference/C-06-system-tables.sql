-- Appendix C: Syntax Quick Reference
-- Section: Appendix C: Syntax quick reference > System tables
-- Listing 6 of the chapter, as printed.

-- Runs per job (count runs, not hourly slices)
SELECT job_id, count(DISTINCT run_id) AS runs
FROM system.lakeflow.job_run_timeline
WHERE period_start_time > current_timestamp() - INTERVAL 7 DAYS
GROUP BY job_id;

-- Expectation results from a pipeline event log
SELECT e.name, sum(e.passed_records) AS passed, sum(e.failed_records) AS failed
FROM (SELECT explode(from_json(details:flow_progress.data_quality.expectations,
        'array<struct<name:string, dataset:string, passed_records:bigint, failed_records:bigint>>')) AS e
      FROM event_log('<pipeline-id>') WHERE event_type = 'flow_progress')
GROUP BY ALL;
