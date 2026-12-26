-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: Privileges, ownership and MANAGE > Seeing and checking grants
-- Listing 3 of the chapter, as printed.

SHOW GRANTS ON SCHEMA workspace.meridian;
SHOW GRANTS `analysts` ON TABLE workspace.meridian.fact_work_order;

REVOKE SELECT ON SCHEMA workspace.meridian FROM `contractors`;
