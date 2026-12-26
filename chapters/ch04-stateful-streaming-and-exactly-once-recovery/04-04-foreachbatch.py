# Chapter 4: Stateful Streaming and Exactly-Once Recovery
# Section: Checkpoints and exactly-once recovery > foreachBatch
# Listing 4 of the chapter, as printed.

def upsert(batch_df, batch_id):
    # 1. A MERGE on a key is idempotent: running it twice changes nothing.
    #    Keep one row per key first, or MERGE fails on duplicate matches.
    from pyspark.sql import Window, functions as F
    latest = (batch_df
        .withColumn("rn", F.row_number().over(
            Window.partitionBy("equipment_id").orderBy(F.col("event_time").desc())))
        .filter("rn = 1").drop("rn"))
    latest.createOrReplaceTempView("updates")
    batch_df.sparkSession.sql("""
        MERGE INTO workspace.meridian.latest_reading t
        USING updates s ON t.equipment_id = s.equipment_id
        WHEN MATCHED AND s.event_time > t.event_time THEN UPDATE SET *
        WHEN NOT MATCHED THEN INSERT *""")

def append_once(batch_df, batch_id):
    # 2. Delta skips a write whose app ID and version it has already seen.
    #    Batch IDs restart at 0 with a new checkpoint, so change txnAppId too.
    (batch_df.write.format("delta")
        .option("txnAppId", "meridian_readings")
        .option("txnVersion", batch_id)
        .mode("append")
        .saveAsTable("workspace.meridian.readings_copy"))
