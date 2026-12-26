# Chapter 15: Monitoring and Alerting
# Section: Watching jobs: the Jobs UI and the Jobs API > Monitoring from code: REST API, CLI and SDK
# Listing 5 of the chapter, as printed.

databricks jobs list-runs --job-id 123 --completed-only --limit 5
databricks jobs get-run 456789
