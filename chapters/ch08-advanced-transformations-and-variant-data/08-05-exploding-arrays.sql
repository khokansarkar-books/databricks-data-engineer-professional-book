-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: VARIANT > Exploding arrays
-- Listing 5 of the chapter, as printed.

SELECT n.order_id,
       variant_get(p.value, '$.sku', 'string') AS sku,
       variant_get(p.value, '$.qty', 'int') AS qty
FROM workspace.meridian.tech_notes n,
     LATERAL variant_explode(n.note:parts) p;
