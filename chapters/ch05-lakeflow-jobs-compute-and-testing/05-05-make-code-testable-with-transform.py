# Chapter 5: Lakeflow Jobs, Compute, and Testing
# Section: Testing data code > Make code testable with transform
# Listing 5 of the chapter, as printed.

from pyspark.sql import functions as F

def standardize(df):
    return (df.withColumn("region", F.upper(F.trim("region")))
              .select("customer_id", "region"))

result = raw.transform(standardize).transform(add_segment)
