# Chapter 12: Query Tuning and Caching
# Section: Joins, shuffle, skew and spill > Join strategies
# Listing 2 of the chapter, as printed.

from pyspark.sql.functions import broadcast
telemetry.join(broadcast(equipment), "equipment_id")
