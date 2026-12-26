-- Chapter 9: AI Functions and Data Quality
-- Section: Lab: classify the notes, quarantine the gaps > Part B: Quarantine work orders without equipment
-- Listing 9 of the chapter, as printed.

CREATE TEMPORARY VIEW orders_checked AS
SELECT *, (equipment_id IS NOT NULL) AS is_valid
FROM workspace.meridian.work_orders_gate_test;

CREATE OR REFRESH MATERIALIZED VIEW work_orders_clean (
  CONSTRAINT has_equipment EXPECT (is_valid) ON VIOLATION DROP ROW
)
AS SELECT * EXCEPT (is_valid) FROM orders_checked;

CREATE OR REFRESH MATERIALIZED VIEW work_orders_quarantine
AS SELECT * EXCEPT (is_valid) FROM orders_checked WHERE NOT is_valid;
