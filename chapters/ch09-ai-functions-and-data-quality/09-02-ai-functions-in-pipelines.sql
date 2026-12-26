-- Chapter 9: AI Functions and Data Quality
-- Section: AI functions in pipelines
-- Listing 2 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE notes_classified AS
SELECT order_id,
       note,
       ai_classify(note:summary::string,
                   ARRAY('mechanical', 'electrical', 'fluid', 'thermal')) AS root_cause
FROM STREAM(workspace.meridian.tech_notes_stream);
