# Chapter 4: Stateful Streaming and Exactly-Once Recovery
# Section: Output modes and stateful operations > Common stateful operations
# Listing 2 of the chapter, as printed.

from pyspark.sql import functions as F

hourly = (clean
          .groupBy(F.window("event_time", "1 hour"))
          .agg(F.count("*").alias("readings")))
