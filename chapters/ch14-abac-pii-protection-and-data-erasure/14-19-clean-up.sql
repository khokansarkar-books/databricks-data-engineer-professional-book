-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Lab: one ABAC policy and one erasure request > Clean up
-- Listing 19 of the chapter, as printed.

DROP POLICY lab_mask_email ON SCHEMA workspace.meridian;
DROP TABLE customers_copy;
DROP TABLE customers_pseudo;
DROP TABLE customers_lab;
