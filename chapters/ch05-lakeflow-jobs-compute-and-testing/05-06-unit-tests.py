# Chapter 5: Lakeflow Jobs, Compute, and Testing
# Section: Testing data code > Unit tests
# Listing 6 of the chapter, as printed.

from pyspark.testing import assertDataFrameEqual, assertSchemaEqual
from pyspark.sql.types import StructType, StructField, LongType, StringType

def test_standardize_values(spark):
    df = spark.createDataFrame([(2, "south"), (1, " north ")],
                               "customer_id BIGINT, region STRING")
    expected = spark.createDataFrame([(1, "NORTH"), (2, "SOUTH")],
                                     "customer_id BIGINT, region STRING")
    assertDataFrameEqual(df.transform(standardize), expected)

def test_standardize_schema(spark):
    df = spark.createDataFrame([(1, " north ", "x")],
                               "customer_id BIGINT, region STRING, extra STRING")
    expected = StructType([StructField("customer_id", LongType()),
                           StructField("region", StringType())])
    assertSchemaEqual(standardize(df).schema, expected)
