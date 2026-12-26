# Chapter 5: Lakeflow Jobs, Compute, and Testing
# Section: Lab: a regional job with a quality gate > Step 1: Create four small notebooks
# Listing 9 of the chapter, as printed.

rate = spark.sql("""
  SELECT avg(CASE WHEN equipment_id IS NULL THEN 1.0 ELSE 0.0 END)
  FROM workspace.meridian.work_orders_current""").first()[0]
dbutils.jobs.taskValues.set(key="null_rate", value=float(rate))
print(f"Null rate: {rate:.2%}")
