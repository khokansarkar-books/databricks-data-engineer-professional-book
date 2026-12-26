-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Anonymization and pseudonymization > Why a plain hash is not anonymization
-- Listing 5 of the chapter, as printed.

SELECT count(*) AS matches
FROM customers
WHERE sha2(lower(email), 256) = sha2('customer17@example.com', 256);
-- 1
