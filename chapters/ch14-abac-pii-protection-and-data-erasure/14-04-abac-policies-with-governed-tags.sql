-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Row filters and column masks > ABAC policies with governed tags
-- Listing 4 of the chapter, as printed.

CREATE POLICY contractors_west_only
ON SCHEMA workspace.meridian
ROW FILTER workspace.meridian.is_west
TO `meridian-contractors`
FOR TABLES
MATCH COLUMNS has_tag_value('geo', 'region') AS region_col
USING COLUMNS (region_col);
