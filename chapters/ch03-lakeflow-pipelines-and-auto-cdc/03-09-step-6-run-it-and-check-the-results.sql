-- Chapter 3: Lakeflow Pipelines and AUTO CDC
-- Section: Lab: bronze to gold for Meridian work orders > Step 6: Run it and check the results
-- Listing 9 of the chapter, as printed.

SELECT status, count(*) FROM workspace.meridian.work_orders_current GROUP BY status;

SELECT count(*) AS versions, count_if(__END_AT IS NULL) AS current_rows
FROM workspace.meridian.work_orders_history;

SELECT * FROM workspace.meridian.completed_orders_by_model ORDER BY model;
