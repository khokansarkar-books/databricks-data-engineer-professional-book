-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Row filters and column masks > Per-table filters and masks
-- Listing 1 of the chapter, as printed.

-- Mask: engineers see the real email, everyone else sees a partial one
CREATE OR REPLACE FUNCTION workspace.meridian.mask_email(email STRING)
RETURNS STRING
RETURN CASE
  WHEN is_account_group_member('meridian-engineers') THEN email
  ELSE concat(left(email, 1), '***@', substring_index(email, '@', -1))
END;

ALTER TABLE workspace.meridian.customers_silver
  ALTER COLUMN email SET MASK workspace.meridian.mask_email;

-- Row filter: contractors only see the West region
CREATE OR REPLACE FUNCTION workspace.meridian.west_only(region STRING)
RETURN NOT is_account_group_member('meridian-contractors') OR region = 'West';

ALTER TABLE workspace.meridian.customers_silver
  SET ROW FILTER workspace.meridian.west_only ON (region);
