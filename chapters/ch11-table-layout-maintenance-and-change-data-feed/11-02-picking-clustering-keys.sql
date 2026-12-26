-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Choosing a layout > Picking clustering keys
-- Listing 2 of the chapter, as printed.
-- FRAGMENT: part of a larger statement or file; it does not run on its own.

-- New table
CREATE TABLE workspace.meridian.telemetry (...) CLUSTER BY (equipment_id, event_date);

-- Change keys later; existing data is reclustered gradually
ALTER TABLE workspace.meridian.telemetry CLUSTER BY (event_date);

-- Let Databricks decide
ALTER TABLE workspace.meridian.telemetry CLUSTER BY AUTO;

-- Convert a partitioned table (Databricks Runtime 18.1 and above)
ALTER TABLE workspace.meridian.telemetry_old
REPLACE PARTITIONED BY WITH CLUSTER BY (equipment_id);
