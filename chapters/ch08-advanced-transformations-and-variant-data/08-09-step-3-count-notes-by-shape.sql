-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: Lab: technician notes and repeat failures > Step 3: Count notes by shape
-- Listing 9 of the chapter, as printed.

SELECT count_if(note:parts IS NOT NULL)     AS with_parts,
       count_if(variant_get(note, '$.follow_up', 'string') IS NOT NULL) AS with_follow_up
FROM workspace.meridian.tech_notes;
