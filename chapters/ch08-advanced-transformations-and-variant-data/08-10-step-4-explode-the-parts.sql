-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: Lab: technician notes and repeat failures > Step 4: Explode the parts
-- Listing 10 of the chapter, as printed.

SELECT count(*) AS part_lines,
       sum(variant_get(p.value, '$.qty', 'int')) AS total_qty
FROM workspace.meridian.tech_notes,
     LATERAL variant_explode(variant_get(note, '$.parts')) p;
