# Appendix C: Syntax Quick Reference
# Section: Appendix C: Syntax quick reference > CLI and SDK
# Listing 7 of the chapter, as printed.

databricks bundle validate -t prod
databricks bundle deploy -t dev
databricks bundle run -t dev meridian_nightly
databricks bundle destroy -t dev
databricks jobs list-runs --job-id 123 --completed-only --limit 5
databricks jobs repair-run 456789 --rerun-all-failed-tasks
