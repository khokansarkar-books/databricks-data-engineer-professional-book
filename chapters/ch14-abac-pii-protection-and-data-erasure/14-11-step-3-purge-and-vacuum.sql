-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Deleting data for good > Step 3: purge and vacuum
-- Listing 11 of the chapter, as printed.

REORG TABLE workspace.meridian.customers_bronze APPLY (PURGE);
VACUUM workspace.meridian.customers_bronze;   -- removes files older than the retention period
