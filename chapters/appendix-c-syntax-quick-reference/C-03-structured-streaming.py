# Appendix C: Syntax Quick Reference
# Section: Appendix C: Syntax quick reference > Structured Streaming
# Listing 3 of the chapter, as printed.

(spark.readStream.format("cloudFiles")
   .option("cloudFiles.format", "json")
   .option("cloudFiles.schemaLocation", "/Volumes/workspace/meridian/chk/telemetry_schema")
   .option("cloudFiles.schemaEvolutionMode", "addNewColumns")
   .load("/Volumes/workspace/meridian/landing/telemetry")
   .withWatermark("event_time", "3 hours")
   .dropDuplicatesWithinWatermark(["event_id"])
   .writeStream
   .option("checkpointLocation", "/Volumes/workspace/meridian/chk/telemetry")
   .trigger(availableNow=True)
   .toTable("workspace.meridian.telemetry_clean"))

# Upsert each micro-batch
def upsert(batch_df, batch_id):
    batch_df.createOrReplaceTempView("updates")
    batch_df.sparkSession.sql("""
      MERGE INTO workspace.meridian.work_orders_current t USING updates s ON t.order_id = s.order_id
      WHEN MATCHED THEN UPDATE SET * WHEN NOT MATCHED THEN INSERT *""")

stream_df.writeStream.foreachBatch(upsert).option("checkpointLocation", "...").start()

# Read changes from a Delta table
spark.readStream.option("readChangeFeed", "true").table("workspace.meridian.work_orders")
# Ignore updates and deletes in a Delta source
spark.readStream.option("skipChangeCommits", "true").table("workspace.meridian.customers_bronze")
