-- Chapter 5: Lakeflow Jobs, Compute, and Testing
-- Section: Lab: a regional job with a quality gate > Step 4: Fail the gate on purpose
-- Listing 10 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.work_orders_gate_test AS
SELECT order_id, status,
       CASE WHEN order_id % 10 = 0 THEN NULL ELSE equipment_id END AS equipment_id
FROM workspace.meridian.work_orders_current;
