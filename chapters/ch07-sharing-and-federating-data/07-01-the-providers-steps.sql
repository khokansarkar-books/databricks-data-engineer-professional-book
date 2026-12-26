-- Chapter 7: Sharing and Federating Data
-- Section: OpenSharing > The provider’s steps
-- Listing 1 of the chapter, as printed.

-- 1. Create the share and add assets
CREATE SHARE meridian_parts_share COMMENT 'Completed work orders by equipment model, for the parts supplier';
ALTER SHARE meridian_parts_share ADD MATERIALIZED VIEW workspace.meridian.completed_orders_by_model;

-- 2a. If the partner uses Databricks: a recipient by sharing identifier
CREATE RECIPIENT parts_supplier USING ID 'aws:us-west-2:<metastore-uuid>';

-- 2b. Or an open recipient, with a bearer token
CREATE RECIPIENT parts_supplier_open;

-- 3. Grant access
GRANT SELECT ON SHARE meridian_parts_share TO RECIPIENT parts_supplier;
