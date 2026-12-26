-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Deletion vectors, OPTIMIZE and VACUUM > How deletion vectors help
-- Listing 3 of the chapter, as printed.

ALTER TABLE workspace.meridian.work_orders
SET TBLPROPERTIES ('delta.enableDeletionVectors' = true);
