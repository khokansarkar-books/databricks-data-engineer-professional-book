# Chapter 11: Table Layout, Maintenance, and Change Data Feed
# Section: Change Data Feed > Reading changes
# Listing 5 of the chapter, as printed.

# Batch
spark.read.option("readChangeFeed", "true").option("startingVersion", 5) \
     .table("workspace.meridian.work_orders")

# Streaming: each micro-batch gets only new changes
spark.readStream.option("readChangeFeed", "true") \
     .table("workspace.meridian.work_orders")
