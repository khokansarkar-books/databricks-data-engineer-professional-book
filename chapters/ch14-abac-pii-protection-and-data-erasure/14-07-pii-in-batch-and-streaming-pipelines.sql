-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: PII in batch and streaming pipelines
-- Listing 7 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE customers_silver
AS SELECT
  customer_id,
  sha2(concat(secret('meridian', 'pii-salt'), lower(email)), 256) AS email_token,
  region
FROM STREAM(customers_bronze);
