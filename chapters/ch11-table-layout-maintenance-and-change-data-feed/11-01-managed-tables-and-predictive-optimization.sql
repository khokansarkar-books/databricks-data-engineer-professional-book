-- Chapter 11: Table Layout, Maintenance, and Change Data Feed
-- Section: Managed tables and predictive optimization
-- Listing 1 of the chapter, as printed.

ALTER CATALOG workspace ENABLE PREDICTIVE OPTIMIZATION;
ALTER TABLE workspace.meridian.telemetry INHERIT PREDICTIVE OPTIMIZATION;
