-- Appendix C: Syntax Quick Reference
-- Section: Appendix C: Syntax quick reference > Unity Catalog security
-- Listing 5 of the chapter, as printed.

GRANT USE CATALOG ON CATALOG workspace TO `meridian-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA workspace.meridian TO `meridian-analysts`;
ALTER TABLE workspace.meridian.fact_work_order OWNER TO `meridian-engineers`;

-- Row filter and column mask
ALTER TABLE workspace.meridian.customers_silver SET ROW FILTER workspace.meridian.west_only ON (region);
ALTER TABLE workspace.meridian.customers_silver ALTER COLUMN phone SET MASK workspace.meridian.mask_phone;

-- Tags and an ABAC policy
ALTER TABLE workspace.meridian.customers_silver ALTER COLUMN email SET TAGS ('pii' = 'email');
CREATE POLICY mask_pii_email ON SCHEMA workspace.meridian
COLUMN MASK workspace.meridian.partial_email
TO `account users` EXCEPT `meridian-engineers`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'email') AS email_col
ON COLUMN email_col;
