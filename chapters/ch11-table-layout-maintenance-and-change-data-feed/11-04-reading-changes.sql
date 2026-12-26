-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Change Data Feed > Reading changes
-- Listing 4 of the chapter, as printed.

-- Batch: changes since version 5
SELECT * FROM table_changes('workspace.meridian.work_orders', 5);
