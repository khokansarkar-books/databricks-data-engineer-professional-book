# Chapter 2: Python Projects, Dependencies, and UDFs
# Section: Lab: package the Meridian scoring code > Step 2: Write a test
# Listing 8 of the chapter, as printed.

from datetime import datetime
import pytest
from pyspark.sql import SparkSession
from pyspark.testing import assertDataFrameEqual
from meridian.scoring import add_urgency, only_open

@pytest.fixture(scope="session")
def spark():
    return SparkSession.builder.getOrCreate()

def test_urgency_is_capped_and_ordered(spark):
    t0, now = datetime(2026, 12, 1, 0, 0), datetime(2026, 12, 1, 10, 0)
    orders = spark.createDataFrame(
        [(1, "open", "PM-10", 60.0, t0, now),
         (2, "open", "HX-200", 85.0, t0, now),
         (3, "completed", "HX-200", 90.0, t0, now)],
        "order_id INT, status STRING, model STRING, temperature_c DOUBLE, "
        "opened_at TIMESTAMP, as_of TIMESTAMP")

    result = orders.transform(only_open).transform(add_urgency).select("order_id", "urgency")

    expected = spark.createDataFrame([(1, 20), (2, 90)], "order_id INT, urgency INT")
    assertDataFrameEqual(result, expected)
