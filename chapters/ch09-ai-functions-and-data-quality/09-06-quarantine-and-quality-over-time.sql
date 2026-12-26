-- Chapter 9: AI Functions and Data Quality
-- Section: Quarantine and quality over time
-- Listing 6 of the chapter, as printed.

CREATE TEMPORARY VIEW work_orders_checked AS
SELECT *,
       (equipment_id IS NOT NULL AND status IS NOT NULL) AS is_valid
FROM STREAM(work_orders_bronze);

CREATE OR REFRESH STREAMING TABLE work_orders_silver (
  CONSTRAINT valid_row EXPECT (is_valid) ON VIOLATION DROP ROW
)
AS SELECT * EXCEPT (is_valid) FROM STREAM(work_orders_checked);

CREATE OR REFRESH STREAMING TABLE work_orders_quarantine
AS SELECT * EXCEPT (is_valid) FROM STREAM(work_orders_checked)
WHERE NOT is_valid;
