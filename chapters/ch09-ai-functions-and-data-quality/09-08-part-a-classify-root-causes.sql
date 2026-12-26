-- Chapter 9: AI Functions and Data Quality
-- Section: Lab: classify the notes, quarantine the gaps > Part A: Classify root causes
-- Listing 8 of the chapter, as printed.

WITH sample AS (
  SELECT variant_get(note, '$.summary', 'string') AS summary
  FROM workspace.meridian.tech_notes
  ORDER BY order_id LIMIT 200),
labelled AS (
  SELECT summary,
         ai_classify(summary, ARRAY('mechanical', 'electrical', 'fluid', 'thermal')) AS ai_label,
         CASE summary WHEN 'Found worn belt'    THEN 'mechanical'
                      WHEN 'Found sensor fault' THEN 'electrical'
                      WHEN 'Found leak'         THEN 'fluid'
                      WHEN 'Found overheating'  THEN 'thermal' END AS expected
  FROM sample)
SELECT expected, ai_label, count(*) AS notes
FROM labelled
GROUP BY ALL
ORDER BY expected, notes DESC;
