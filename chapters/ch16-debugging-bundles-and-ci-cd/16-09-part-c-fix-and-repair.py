# Chapter 16: Debugging, Bundles, and CI/CD
# Section: Lab: break, repair and redeploy the nightly job > Part C: fix and repair
# Listing 9 of the chapter, as printed.

bad = spark.sql("SELECT count_if(try_cast(qty AS INT) IS NULL) AS n FROM workspace.meridian.tech_note_parts").first().n
dbutils.jobs.taskValues.set(key="bad_rows", value=bad)
