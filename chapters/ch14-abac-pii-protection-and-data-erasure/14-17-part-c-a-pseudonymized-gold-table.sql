-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Lab: one ABAC policy and one erasure request > Part C: a pseudonymized gold table
-- Listing 17 of the chapter, as printed.

CREATE OR REPLACE TABLE customers_pseudo AS
SELECT sha2(concat('lab-only-salt', lower(email)), 256) AS customer_token,
       region
FROM customers_lab;

SELECT region, count(*) AS n FROM customers_pseudo GROUP BY region ORDER BY n;
