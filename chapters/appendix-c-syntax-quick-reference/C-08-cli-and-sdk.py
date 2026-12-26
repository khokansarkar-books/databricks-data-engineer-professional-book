# Appendix C: Syntax Quick Reference
# Section: Appendix C: Syntax quick reference > CLI and SDK
# Listing 8 of the chapter, as printed.

from databricks.sdk import WorkspaceClient
w = WorkspaceClient()
w.jobs.run_now(job_id=123, job_parameters={"run_date": "2026-12-15"}).result()
