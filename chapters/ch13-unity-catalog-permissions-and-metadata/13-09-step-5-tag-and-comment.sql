-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: Lab: roles for Meridian > Step 5: Tag and comment
-- Listing 9 of the chapter, as printed.

COMMENT ON TABLE workspace.meridian.fact_work_order IS
  'One row per completed work order. first_time_fix = 1 when no follow-up visit was requested.';

ALTER TABLE workspace.meridian.fact_work_order SET TAGS ('domain' = 'service', 'tier' = 'gold');
ALTER TABLE workspace.meridian.dim_customer ALTER COLUMN name SET TAGS ('pii' = 'name');

SELECT table_name, column_name, tag_name, tag_value
FROM workspace.information_schema.column_tags
WHERE schema_name = 'meridian';
