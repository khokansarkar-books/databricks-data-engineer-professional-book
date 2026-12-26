-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Deleting data for good > Step 1: delete in the source layer
-- Listing 9 of the chapter, as printed.

MERGE INTO workspace.meridian.customers_bronze AS t
USING (SELECT customer_id FROM workspace.meridian.erasure_requests) AS s
ON t.customer_id = s.customer_id
WHEN MATCHED THEN DELETE;
