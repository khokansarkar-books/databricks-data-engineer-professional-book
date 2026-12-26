-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: Lab: roles for Meridian > Step 6: Offboard the contractor
-- Listing 10 of the chapter, as printed.

REVOKE SELECT ON TABLE workspace.meridian.fact_work_order FROM `meridian-contractors`;
REVOKE SELECT ON TABLE workspace.meridian.dim_equipment  FROM `meridian-contractors`;
REVOKE USE SCHEMA ON SCHEMA workspace.meridian FROM `meridian-contractors`;
