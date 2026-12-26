-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: Tags and comments > Tags
-- Listing 5 of the chapter, as printed.

ALTER TABLE workspace.meridian.fact_work_order
  SET TAGS ('domain' = 'service', 'tier' = 'gold', 'owner_team' = 'reliability');

ALTER TABLE workspace.meridian.dim_customer
  ALTER COLUMN email SET TAGS ('pii' = 'email');
ALTER TABLE workspace.meridian.dim_customer
  ALTER COLUMN phone SET TAGS ('pii' = 'phone');
