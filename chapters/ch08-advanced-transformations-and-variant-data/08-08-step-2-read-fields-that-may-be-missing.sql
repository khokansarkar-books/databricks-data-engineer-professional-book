-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: Lab: technician notes and repeat failures > Step 2: Read fields that may be missing
-- Listing 8 of the chapter, as printed.

SELECT order_id,
       variant_get(note, '$.summary', 'string')       AS summary,
       variant_get(note, '$.follow_up.days', 'int')   AS follow_up_days,
       variant_get(note, '$.parts[0].sku', 'string')  AS first_sku
FROM workspace.meridian.tech_notes
WHERE order_id IN (3, 21, 42)
ORDER BY order_id;
