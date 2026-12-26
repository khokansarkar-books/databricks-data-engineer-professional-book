-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Deleting data for good > Step 1: delete in the source layer
-- Listing 8 of the chapter, as printed.

DELETE FROM workspace.meridian.customers_bronze WHERE customer_id = 17;
