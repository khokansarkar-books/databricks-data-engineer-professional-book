# Chapter 6: Ingesting Files, Events, and Database Changes
# Section: Message buses
# Listing 4 of the chapter, as printed.

raw = (spark.readStream.format("kafka")
       .option("kafka.bootstrap.servers", "broker1:9092")
       .option("subscribe", "meridian.telemetry")
       .option("startingOffsets", "earliest")
       .load())

readings = raw.selectExpr("CAST(value AS STRING) AS payload", "offset", "timestamp")
