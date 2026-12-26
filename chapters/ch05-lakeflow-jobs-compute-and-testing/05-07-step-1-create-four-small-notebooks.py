# Chapter 5: Lakeflow Jobs, Compute, and Testing
# Section: Lab: a regional job with a quality gate > Step 1: Create four small notebooks
# Listing 7 of the chapter, as printed.

regions = [r.region for r in spark.read.option("header", True)
           .csv("/Volumes/workspace/meridian/landing/customers")
           .select("region").distinct().orderBy("region").collect()]
dbutils.jobs.taskValues.set(key="regions", value=regions)
print(regions)
