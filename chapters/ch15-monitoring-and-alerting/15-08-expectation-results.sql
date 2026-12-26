-- Chapter 15: Monitoring and Alerting
-- Section: Pipeline event logs > Expectation results
-- Listing 8 of the chapter, as printed.

SELECT
  e.dataset,
  e.name AS expectation,
  sum(e.passed_records) AS passed,
  sum(e.failed_records) AS failed
FROM (
  SELECT explode(from_json(
           details:flow_progress.data_quality.expectations,
           'array<struct<name:string, dataset:string, passed_records:bigint, failed_records:bigint>>'
         )) AS e
  FROM event_log('<pipeline-id>')
  WHERE event_type = 'flow_progress'
)
GROUP BY ALL;
