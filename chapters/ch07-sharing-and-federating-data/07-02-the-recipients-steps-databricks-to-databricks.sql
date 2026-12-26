-- Chapter 7: Sharing and Federating Data
-- Section: OpenSharing > The recipient’s steps (Databricks-to-Databricks)
-- Listing 2 of the chapter, as printed.

SHOW SHARES IN PROVIDER meridian;
CREATE CATALOG meridian_shared USING SHARE meridian.meridian_parts_share;
SELECT * FROM meridian_shared.meridian.completed_orders_by_model;
