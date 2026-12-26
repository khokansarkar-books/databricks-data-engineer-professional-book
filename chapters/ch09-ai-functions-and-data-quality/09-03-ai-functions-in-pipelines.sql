-- Chapter 9: AI Functions and Data Quality
-- Section: AI functions in pipelines
-- Listing 3 of the chapter, as printed.
-- FRAGMENT: part of a larger statement or file; it does not run on its own.

ai_query(
  'system.ai.claude-sonnet-4-5',
  'Extract the fault and urgency from this note: ' || note_text,
  responseFormat => '{
    "type": "json_schema",
    "json_schema": {
      "name": "fault",
      "schema": {
        "type": "object",
        "properties": {
          "fault":   {"type": "string"},
          "urgency": {"type": "string", "enum": ["low", "medium", "high"]}
        }
      }
    }
  }')
