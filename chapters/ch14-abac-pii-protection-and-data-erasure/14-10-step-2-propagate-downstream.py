# Chapter 14: ABAC, PII Protection, and Data Erasure
# Section: Deleting data for good > Step 2: propagate downstream
# Listing 10 of the chapter, as printed.

(spark.readStream
   .option("skipChangeCommits", "true")
   .table("workspace.meridian.customers_bronze"))
