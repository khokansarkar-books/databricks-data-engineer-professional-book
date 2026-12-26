-- Chapter 6: Ingesting Files, Events, and Database Changes
-- Section: Message buses
-- Listing 3 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE telemetry_kafka_bronze AS
SELECT
  CAST(value AS STRING) AS payload,
  topic, partition, offset, timestamp
FROM STREAM read_kafka(
  bootstrapServers => 'broker1:9092',
  subscribe => 'meridian.telemetry');
