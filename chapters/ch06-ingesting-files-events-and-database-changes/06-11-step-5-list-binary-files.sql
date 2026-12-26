-- Chapter 6: Ingesting Files, Events, and Database Changes
-- Section: Lab: a partner feed that changes shape > Step 5: List binary files
-- Listing 11 of the chapter, as printed.

SELECT path, length
FROM read_files('/Volumes/workspace/meridian/landing/telemetry', format => 'binaryFile');
