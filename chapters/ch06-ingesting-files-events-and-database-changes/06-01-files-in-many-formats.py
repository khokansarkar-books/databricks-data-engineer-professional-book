# Chapter 6: Ingesting Files, Events, and Database Changes
# Section: Files in many formats
# Listing 1 of the chapter, as printed.

(spark.readStream.format("cloudFiles")
    .option("cloudFiles.format", "csv")
    .option("header", True)
    .option("cloudFiles.schemaLocation", "/Volumes/.../_schemas/customers")
    .option("cloudFiles.inferColumnTypes", True)
    .option("cloudFiles.schemaHints", "customer_id BIGINT")
    .load("/Volumes/.../partner_drop"))
