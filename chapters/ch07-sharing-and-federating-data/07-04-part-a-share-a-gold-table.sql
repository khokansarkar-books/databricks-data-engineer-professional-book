-- Chapter 7: Sharing and Federating Data
-- Section: Lab: share with the supplier, federate with planning > Part A: Share a gold table
-- Listing 4 of the chapter, as printed.

CREATE SHARE IF NOT EXISTS meridian_parts_share
COMMENT 'Completed work orders by equipment model, for the parts supplier';

ALTER SHARE meridian_parts_share
ADD MATERIALIZED VIEW workspace.meridian.completed_orders_by_model;

SHOW ALL IN SHARE meridian_parts_share;
