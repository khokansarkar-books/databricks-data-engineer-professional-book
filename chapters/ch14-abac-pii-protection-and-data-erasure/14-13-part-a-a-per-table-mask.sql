-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Lab: one ABAC policy and one erasure request > Part A: a per-table mask
-- Listing 13 of the chapter, as printed.

USE CATALOG workspace;
USE SCHEMA meridian;

CREATE OR REPLACE TABLE customers_lab AS
SELECT * FROM read_files('/Volumes/workspace/meridian/landing/customers',
                         format => 'csv', header => true, inferColumnTypes => true);

CREATE OR REPLACE FUNCTION mask_phone(phone STRING)
RETURNS STRING
RETURN CASE WHEN is_account_group_member('meridian-engineers') THEN phone
            ELSE concat(left(phone, 3), '-****') END;

ALTER TABLE customers_lab ALTER COLUMN phone SET MASK mask_phone;

SELECT customer_id, phone FROM customers_lab WHERE customer_id IN (17, 18);
