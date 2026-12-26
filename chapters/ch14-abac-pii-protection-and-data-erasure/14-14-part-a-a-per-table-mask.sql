-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Lab: one ABAC policy and one erasure request > Part A: a per-table mask
-- Listing 14 of the chapter, as printed.

ALTER TABLE customers_lab ALTER COLUMN phone DROP MASK;
