# Chapter 5: Lakeflow Jobs, Compute, and Testing
# Section: Lab: a regional job with a quality gate > Step 1: Create four small notebooks
# Listing 8 of the chapter, as printed.

dbutils.widgets.text("region", "")
region = dbutils.widgets.get("region")

count = (spark.read.option("header", True)
         .csv("/Volumes/workspace/meridian/landing/customers")
         .where(f"region = '{region}'").count())
print(f"{region}: {count} customers")
