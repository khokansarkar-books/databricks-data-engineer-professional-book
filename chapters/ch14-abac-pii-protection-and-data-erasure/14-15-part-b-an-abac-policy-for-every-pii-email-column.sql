-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Lab: one ABAC policy and one erasure request > Part B: an ABAC policy for every `pii=email` column
-- Listing 15 of the chapter, as printed.

ALTER TABLE customers_lab ALTER COLUMN email SET TAGS ('pii' = 'email');

CREATE OR REPLACE FUNCTION partial_email(email STRING)
RETURNS STRING
RETURN concat(left(email, 1), '***@', substring_index(email, '@', -1));

CREATE POLICY lab_mask_email
ON SCHEMA workspace.meridian
COLUMN MASK workspace.meridian.partial_email
TO `account users`
EXCEPT `meridian-engineers`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'email') AS email_col
ON COLUMN email_col;
