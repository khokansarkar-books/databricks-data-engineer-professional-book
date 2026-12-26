-- Chapter 6: Ingesting Files, Events, and Database Changes
-- Section: Files in many formats > Binary files
-- Listing 2 of the chapter, as printed.

SELECT path, length, modificationTime
FROM read_files('/Volumes/workspace/meridian/landing/manuals', format => 'binaryFile');
