-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Row filters and column masks > ABAC policies with governed tags
-- Listing 2 of the chapter, as printed.

CREATE POLICY mask_pii_email
ON SCHEMA workspace.meridian
COMMENT 'Mask any column tagged pii=email for non-engineers'
COLUMN MASK workspace.meridian.partial_email
TO `account users`
EXCEPT `meridian-engineers`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'email') AS email_col
ON COLUMN email_col;
