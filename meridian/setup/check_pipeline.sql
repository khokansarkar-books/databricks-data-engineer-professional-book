-- Chapter 3, Step 6: check the pipeline results
SELECT status, count(*) FROM workspace.meridian.work_orders_current GROUP BY status;

SELECT count(*) AS versions, count_if(__END_AT IS NULL) AS current_rows
FROM workspace.meridian.work_orders_history;

SELECT * FROM workspace.meridian.completed_orders_by_model ORDER BY model;
