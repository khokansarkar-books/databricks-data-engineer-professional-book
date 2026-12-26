# Chapter 15: Monitoring and Alerting
# Section: Watching jobs: the Jobs UI and the Jobs API > Monitoring from code: REST API, CLI and SDK
# Listing 4 of the chapter, as printed.

curl -s -H "Authorization: Bearer $DATABRICKS_TOKEN" \
  "$DATABRICKS_HOST/api/2.2/jobs/runs/list?job_id=123&completed_only=true&limit=5"
