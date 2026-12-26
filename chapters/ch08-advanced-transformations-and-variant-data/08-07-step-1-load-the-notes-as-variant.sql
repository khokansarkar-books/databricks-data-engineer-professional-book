-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: Lab: technician notes and repeat failures > Step 1: Load the notes as VARIANT
-- Listing 7 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.tech_notes AS
SELECT order_id, parse_json(note_json) AS note
FROM read_files('/Volumes/workspace/meridian/landing/tech_notes', format => 'json');

SELECT schema_of_variant(note) FROM workspace.meridian.tech_notes WHERE order_id = 42;
