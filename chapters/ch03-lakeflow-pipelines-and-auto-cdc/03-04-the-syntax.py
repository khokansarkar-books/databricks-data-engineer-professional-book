# Chapter 3: Lakeflow Pipelines and AUTO CDC
# Section: AUTO CDC > The syntax
# Listing 4 of the chapter, as printed.

from pyspark import pipelines as dp
from pyspark.sql.functions import col, expr

dp.create_streaming_table("work_orders_current")

dp.create_auto_cdc_flow(
    target="work_orders_current",
    source="work_orders_bronze",
    keys=["order_id"],
    sequence_by=col("seq"),
    apply_as_deletes=expr("op = 'DELETE'"),
    except_column_list=["op", "seq"],
    stored_as_scd_type=1)
