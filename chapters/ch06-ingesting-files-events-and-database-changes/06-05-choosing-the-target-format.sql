-- Chapter 6: Ingesting Files, Events, and Database Changes
-- Section: CDC pipelines with Delta or Iceberg targets > Choosing the target format
-- Listing 5 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE telemetry_iceberg
USING ICEBERG
AS SELECT * FROM STREAM read_files(
  '/Volumes/workspace/meridian/landing/telemetry', format => 'json');
