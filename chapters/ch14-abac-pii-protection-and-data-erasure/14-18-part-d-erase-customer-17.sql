-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Lab: one ABAC policy and one erasure request > Part D: erase customer 17
-- Listing 18 of the chapter, as printed.

-- 1. Delete in the source and the derived tables
DELETE FROM customers_lab  WHERE customer_id = 17;
DELETE FROM customers_copy WHERE customer_id = 17;
DELETE FROM customers_pseudo
 WHERE customer_token = sha2(concat('lab-only-salt', 'customer17@example.com'), 256);

-- 2. Check: still visible in history?
DESCRIBE HISTORY customers_lab;
SELECT count(*) FROM customers_lab VERSION AS OF 0 WHERE customer_id = 17;  -- still 1

-- 3. Purge deletion-vector rows, then vacuum
REORG TABLE customers_lab APPLY (PURGE);
VACUUM customers_lab;
