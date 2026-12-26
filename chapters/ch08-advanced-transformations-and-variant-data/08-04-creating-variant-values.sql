-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: VARIANT > Creating VARIANT values
-- Listing 4 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.tech_notes AS
SELECT order_id, parse_json(note_json) AS note
FROM read_files('/Volumes/workspace/meridian/landing/tech_notes', format => 'json');
