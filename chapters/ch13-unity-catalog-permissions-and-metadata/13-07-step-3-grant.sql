-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: Lab: roles for Meridian > Step 3: Grant
-- Listing 7 of the chapter, as printed.

-- Engineers: build in the schema
GRANT USE CATALOG ON CATALOG workspace TO `meridian-engineers`;
GRANT USE SCHEMA, CREATE TABLE, CREATE FUNCTION, SELECT, MODIFY
  ON SCHEMA workspace.meridian TO `meridian-engineers`;

-- Analysts: read everything in the schema, now and later
GRANT USE CATALOG ON CATALOG workspace TO `meridian-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA workspace.meridian TO `meridian-analysts`;

-- Contractor: two tables only
GRANT USE CATALOG ON CATALOG workspace TO `meridian-contractors`;
GRANT USE SCHEMA ON SCHEMA workspace.meridian TO `meridian-contractors`;
GRANT SELECT ON TABLE workspace.meridian.fact_work_order TO `meridian-contractors`;
GRANT SELECT ON TABLE workspace.meridian.dim_equipment  TO `meridian-contractors`;
