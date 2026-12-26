-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: Tags and comments > Comments
-- Listing 4 of the chapter, as printed.

COMMENT ON TABLE workspace.meridian.fact_work_order IS
  'One row per completed work order. first_time_fix = 1 when no follow-up visit was requested.';

ALTER TABLE workspace.meridian.fact_work_order
  ALTER COLUMN first_time_fix COMMENT '1 if no follow-up visit was requested, else 0';
