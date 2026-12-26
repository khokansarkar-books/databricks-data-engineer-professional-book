# Chapter 3: Lakeflow Pipelines and AUTO CDC
# Section: Auto Loader inside a pipeline
# Listing 2 of the chapter, as printed.

from pyspark import pipelines as dp

@dp.table(comment="Raw sensor readings")
def telemetry_bronze():
    return (spark.readStream.format("cloudFiles")
            .option("cloudFiles.format", "json")
            .load("/Volumes/workspace/meridian/landing/telemetry"))

@dp.materialized_view(comment="Average temperature per equipment")
def telemetry_summary():
    return (spark.read.table("telemetry_bronze")
            .groupBy("equipment_id").avg("temperature_c"))
