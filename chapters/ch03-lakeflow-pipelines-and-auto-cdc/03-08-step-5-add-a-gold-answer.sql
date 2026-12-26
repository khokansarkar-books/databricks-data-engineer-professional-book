-- Chapter 3: Lakeflow Pipelines and AUTO CDC
-- Section: Lab: bronze to gold for Meridian work orders > Step 5: Add a gold answer
-- Listing 8 of the chapter, as printed.

CREATE OR REFRESH MATERIALIZED VIEW completed_orders_by_model
COMMENT 'Completed work orders per equipment model'
AS SELECT e.model, count(*) AS completed_orders
FROM work_orders_current w
JOIN read_files('/Volumes/workspace/meridian/landing/equipment',
                format => 'csv', header => true) e
  ON w.equipment_id = e.equipment_id
WHERE w.status = 'completed'
GROUP BY e.model;
