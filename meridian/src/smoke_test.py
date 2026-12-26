"""Fail the run if the core Meridian tables are missing or empty (used by ci/deploy-prod.yml)."""
from pyspark.sql import SparkSession

spark = SparkSession.builder.getOrCreate()
for table in ["work_orders_current", "work_orders_history", "completed_orders_by_model"]:
    rows = spark.table(f"workspace.meridian.{table}").count()
    print(f"{table:28} {rows:>6}")
    if rows == 0:
        raise SystemExit(f"{table} is empty")
print("Smoke test passed")
