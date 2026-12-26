# Chapter 5: Lakeflow Jobs, Compute, and Testing
# Section: Lab: a regional job with a quality gate > Step 5: Export the job
# Listing 11 of the chapter, as printed.

databricks jobs create --json @job.json
databricks jobs run-now <new-job-id>
