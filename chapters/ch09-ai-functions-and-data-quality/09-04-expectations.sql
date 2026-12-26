-- Chapter 9: AI Functions and Data Quality
-- Section: Expectations
-- Listing 4 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE work_orders_silver (
  CONSTRAINT has_order_id   EXPECT (order_id IS NOT NULL) ON VIOLATION FAIL UPDATE,
  CONSTRAINT has_equipment  EXPECT (equipment_id IS NOT NULL) ON VIOLATION DROP ROW,
  CONSTRAINT nothing_rescued EXPECT (_rescued_data IS NULL)
)
AS SELECT * FROM STREAM(work_orders_bronze);
