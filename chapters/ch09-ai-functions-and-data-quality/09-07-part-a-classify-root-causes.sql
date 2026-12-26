-- Chapter 9: AI Functions and Data Quality
-- Section: Lab: classify the notes, quarantine the gaps > Part A: Classify root causes
-- Listing 7 of the chapter, as printed.

SELECT order_id,
       variant_get(note, '$.summary', 'string') AS summary,
       ai_classify(variant_get(note, '$.summary', 'string'),
                   ARRAY('mechanical', 'electrical', 'fluid', 'thermal')) AS root_cause
FROM workspace.meridian.tech_notes
ORDER BY order_id
LIMIT 20;
