-- Chapter 15: Monitoring and Alerting
-- Section: Pipeline event logs
-- Listing 7 of the chapter, as printed.

SELECT * FROM event_log('<pipeline-id>');
SELECT * FROM event_log(TABLE(workspace.meridian.work_orders_clean));
