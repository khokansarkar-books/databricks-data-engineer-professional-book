# Chapter 15: Monitoring and Alerting
# Section: Watching jobs: the Jobs UI and the Jobs API > Monitoring from code: REST API, CLI and SDK
# Listing 6 of the chapter, as printed.

from databricks.sdk import WorkspaceClient

w = WorkspaceClient()
for run in w.jobs.list_runs(job_id=123, completed_only=True, limit=20):
    # run.state is deprecated in Jobs API 2.2; new code should read run.status
    print(run.run_id, run.state.result_state, run.run_page_url)
