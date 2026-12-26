# Chapter 16: Debugging, Bundles, and CI/CD
# Section: Repairing runs
# Listing 2 of the chapter, as printed.

databricks jobs repair-run 456789 --rerun-all-failed-tasks
w.jobs.repair_run(run_id=456789, rerun_all_failed_tasks=True).result()
