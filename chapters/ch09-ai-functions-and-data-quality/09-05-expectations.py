# Chapter 9: AI Functions and Data Quality
# Section: Expectations
# Listing 5 of the chapter, as printed.

from pyspark import pipelines as dp

@dp.table
@dp.expect_or_fail("has_order_id", "order_id IS NOT NULL")
@dp.expect_or_drop("has_equipment", "equipment_id IS NOT NULL")
@dp.expect("nothing_rescued", "_rescued_data IS NULL")
def work_orders_silver():
    return spark.readStream.table("work_orders_bronze")
