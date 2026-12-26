# Chapter 8: Advanced Transformations and VARIANT Data
# Section: Window functions > Keeping the latest row per key
# Listing 2 of the chapter, as printed.

from pyspark.sql import Window, functions as F

w = Window.partitionBy("order_id").orderBy(F.desc("seq"))
latest = (changes.withColumn("rn", F.row_number().over(w))
                 .where("rn = 1").drop("rn"))
