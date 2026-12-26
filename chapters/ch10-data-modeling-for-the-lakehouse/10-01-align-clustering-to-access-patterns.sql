-- Chapter 10: Data Modeling for the Lakehouse
-- Section: Physical layout > Align clustering to access patterns
-- Listing 1 of the chapter, as printed.
-- FRAGMENT: part of a larger statement or file; it does not run on its own.

CREATE TABLE workspace.meridian.fact_work_order (...)
CLUSTER BY (completed_date, equipment_id);
