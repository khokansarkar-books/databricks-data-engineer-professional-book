# Chapter 2: Python Projects, Dependencies, and UDFs
# Section: Lab: package the Meridian scoring code > Step 1: Create the project files
# Listing 7 of the chapter, as printed.

from pyspark.sql import DataFrame, functions as F

HIGH_RISK_MODELS = ["HX-200"]

def only_open(orders: DataFrame) -> DataFrame:
    return orders.where(F.col("status") != "completed")

def add_urgency(orders: DataFrame) -> DataFrame:
    """Score each open work order from 0 to 100 using built-in functions only."""
    age_hours = (F.unix_timestamp("as_of") - F.unix_timestamp("opened_at")) / 3600
    return orders.withColumn(
        "urgency",
        F.least(F.lit(100),
                F.round(age_hours * 2
                        + F.when(F.col("model").isin(HIGH_RISK_MODELS), 30).otherwise(0)
                        + F.when(F.col("temperature_c") > 80, 40).otherwise(0))
        ).cast("int"))
