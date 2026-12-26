-- Chapter 9: AI Functions and Data Quality
-- Section: AI functions
-- Listing 1 of the chapter, as printed.

SELECT order_id,
       ai_query(
         'system.ai.claude-sonnet-4-5',
         'In five words or fewer, name the most likely root cause: ' || note_text
       ) AS root_cause
FROM notes_sample;
