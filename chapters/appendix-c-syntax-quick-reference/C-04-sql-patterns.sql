-- Appendix C: Syntax Quick Reference
-- Section: Appendix C: Syntax quick reference > SQL patterns
-- Listing 4 of the chapter, as printed.

-- Latest row per key
SELECT * FROM work_orders_cdc
QUALIFY row_number() OVER (PARTITION BY order_id ORDER BY seq DESC) = 1;

-- VARIANT
SELECT note:summary::string AS summary FROM workspace.meridian.tech_notes;
SELECT try_variant_get(note, '$.parts[0].qty', 'int') FROM workspace.meridian.tech_notes;

-- Arrays
SELECT filter(readings, r -> r > 90) FROM telemetry_arrays;

-- Change data feed
SELECT * FROM table_changes('workspace.meridian.work_orders', 5, 10);

-- Maintenance
ALTER TABLE workspace.meridian.telemetry CLUSTER BY (equipment_id, event_date);
OPTIMIZE workspace.meridian.telemetry;
REORG TABLE workspace.meridian.customers_bronze APPLY (PURGE);
VACUUM workspace.meridian.customers_bronze;
