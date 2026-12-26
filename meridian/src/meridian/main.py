"""Entry point for the score_orders job (pyproject.toml: score = "meridian.main:main").

The book's bundle points to meridian.main:main but doesn't print this file (see ERRATA.md).
It scores the work orders that were open at a point in time (default: 15 November 2026,
the middle of the Chapter 1 data, when many orders are still open) and saves the result.
Run it for another moment with:  score --as-of 2026-11-20T12:00:00
"""
import argparse

from pyspark.sql import DataFrame, SparkSession, Window, functions as F

from meridian.scoring import add_urgency, only_open

LANDING = "/Volumes/workspace/meridian/landing"
TARGET = "workspace.meridian.open_order_urgency"


DEFAULT_AS_OF = "2026-11-15T00:00:00"


def build_orders(changes: DataFrame, equipment: DataFrame, telemetry: DataFrame,
                 as_of: str = DEFAULT_AS_OF) -> DataFrame:
    """One row per work order known at as_of: status by sequence, open time, model, latest temperature."""
    cutoff = F.to_timestamp(F.lit(as_of))
    changes = changes.where(F.to_timestamp("changed_at") <= cutoff)
    telemetry = telemetry.where(F.to_timestamp("event_time") <= cutoff)
    latest = Window.partitionBy("order_id").orderBy(F.col("seq").desc())
    current = (changes.withColumn("rn", F.row_number().over(latest)).where("rn = 1")
               .select("order_id", "equipment_id", "status"))
    opened = changes.groupBy("order_id").agg(F.min(F.to_timestamp("changed_at")).alias("opened_at"))
    last_reading = Window.partitionBy("equipment_id").orderBy(F.col("event_time").desc())
    temps = (telemetry.withColumn("rn", F.row_number().over(last_reading)).where("rn = 1")
             .select("equipment_id", "temperature_c"))
    return (current.join(opened, "order_id")
            .join(equipment.select("equipment_id", "model"), "equipment_id")
            .join(temps, "equipment_id", "left")
            .withColumn("as_of", cutoff))


def score(orders: DataFrame) -> DataFrame:
    return (orders
            .transform(only_open).transform(add_urgency)
            .select("order_id", "equipment_id", "model", "status", "urgency", "as_of"))


def main() -> None:
    parser = argparse.ArgumentParser(prog="score")
    parser.add_argument("--as-of", default=DEFAULT_AS_OF)
    as_of = parser.parse_known_args()[0].as_of
    spark = SparkSession.builder.getOrCreate()
    changes = spark.read.json(f"{LANDING}/work_orders_cdc")
    equipment = spark.read.option("header", True).option("inferSchema", True).csv(f"{LANDING}/equipment")
    telemetry = spark.read.json(f"{LANDING}/telemetry")
    scored = score(build_orders(changes, equipment, telemetry, as_of))
    scored.write.mode("overwrite").saveAsTable(TARGET)
    print(f"Scored {scored.count()} work orders open at {as_of} into {TARGET}")


if __name__ == "__main__":
    main()
