-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: Lab: technician notes and repeat failures > Step 5: Make the join mistake
-- Listing 11 of the chapter, as printed.

SELECT count(*) AS leaks
FROM workspace.meridian.tech_notes n
JOIN workspace.meridian.work_orders_bronze c USING (order_id)
WHERE variant_get(n.note, '$.summary', 'string') = 'Found leak';
