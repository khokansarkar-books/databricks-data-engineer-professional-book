-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Change Data Feed > Turning it on: legacy and automatic
-- Listing 6 of the chapter, as printed.

ALTER TABLE workspace.meridian.work_orders
SET TBLPROPERTIES (delta.enableChangeDataFeed = true);
