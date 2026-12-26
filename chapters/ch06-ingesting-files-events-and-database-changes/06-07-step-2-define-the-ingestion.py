# Chapter 6: Ingesting Files, Events, and Database Changes
# Section: Lab: a partner feed that changes shape > Step 2: Define the ingestion
# Listing 7 of the chapter, as printed.

def ingest():
    q = (spark.readStream.format("cloudFiles")
         .option("cloudFiles.format", "csv")
         .option("header", True)
         .option("cloudFiles.inferColumnTypes", True)
         .option("cloudFiles.schemaLocation", f"{BASE}/_schemas/partner")
         .load(DROP)
         .writeStream
         .option("checkpointLocation", f"{BASE}/_checkpoints/partner")
         .option("mergeSchema", True)
         .trigger(availableNow=True)
         .toTable("workspace.meridian.partner_customers"))
    q.awaitTermination()

ingest()
