# Chapter 4: Stateful Streaming and Exactly-Once Recovery
# Section: Lab: deduplicate, count and recover > Step 2: Define the stream
# Listing 6 of the chapter, as printed.

from pyspark.sql import functions as F

def run_stream(delay="3 hours", tag="main"):
    schema = ("event_id BIGINT, equipment_id INT, temperature_c DOUBLE, "
              "event_time TIMESTAMP, arrived_at TIMESTAMP")
    raw = (spark.readStream.schema(schema)
           .option("maxFilesPerTrigger", 1)
           .json(STREAM_IN))

    clean = (raw.withWatermark("event_time", delay)
                .dropDuplicatesWithinWatermark(["event_id"]))

    hourly = (clean.groupBy(F.window("event_time", "1 hour"))
                   .agg(F.count("*").alias("readings")))

    q1 = (clean.writeStream
          .option("checkpointLocation", f"{CP}/clean_{tag}")
          .trigger(availableNow=True)
          .toTable(f"workspace.meridian.telemetry_clean_{tag}"))
    q2 = (hourly.writeStream.outputMode("append")
          .option("checkpointLocation", f"{CP}/hourly_{tag}")
          .trigger(availableNow=True)
          .toTable(f"workspace.meridian.telemetry_hourly_{tag}"))
    q1.awaitTermination(); q2.awaitTermination()
