-- Chapter 3: Lakeflow Pipelines and AUTO CDC
-- Section: Auto Loader inside a pipeline
-- Listing 1 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE telemetry_bronze
AS SELECT *
FROM STREAM read_files(
  '/Volumes/workspace/meridian/landing/telemetry',
  format => 'json');
