-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: The hierarchy and inheritance > Two rules that answer most questions
-- Listing 1 of the chapter, as printed.

GRANT USE CATALOG ON CATALOG workspace TO `analysts`;
GRANT USE SCHEMA  ON SCHEMA  workspace.meridian TO `analysts`;
GRANT SELECT      ON TABLE   workspace.meridian.fact_work_order TO `analysts`;
