# Appendix C: Syntax Quick Reference
# Section: Appendix C: Syntax quick reference > Lakeflow pipelines (Python)
# Listing 2 of the chapter, as printed.

from pyspark import pipelines as dp

@dp.table
@dp.expect_all_or_drop({"valid_order": "order_id IS NOT NULL", "valid_qty": "qty >= 0"})
def silver_parts():
    return spark.readStream.table("bronze_parts")

@dp.materialized_view
def gold_parts_by_model():
    return spark.read.table("silver_parts").groupBy("model").count()
