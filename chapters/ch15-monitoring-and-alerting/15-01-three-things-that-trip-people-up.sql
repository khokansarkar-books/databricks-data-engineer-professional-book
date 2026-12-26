-- Chapter 15: Monitoring and Alerting
-- Section: System tables > Three things that trip people up
-- Listing 1 of the chapter, as printed.

SELECT *
FROM system.lakeflow.jobs
QUALIFY row_number() OVER (PARTITION BY workspace_id, job_id ORDER BY change_time DESC) = 1
  AND delete_time IS NULL;
