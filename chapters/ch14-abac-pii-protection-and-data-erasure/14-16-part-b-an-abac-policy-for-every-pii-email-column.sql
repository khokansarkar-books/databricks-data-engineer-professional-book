-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Lab: one ABAC policy and one erasure request > Part B: an ABAC policy for every `pii=email` column
-- Listing 16 of the chapter, as printed.

CREATE OR REPLACE TABLE customers_copy AS SELECT customer_id, email FROM customers_lab;
ALTER TABLE customers_copy ALTER COLUMN email SET TAGS ('pii' = 'email');
