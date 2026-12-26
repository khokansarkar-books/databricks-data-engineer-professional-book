# Errata and notes

For the January 2027 edition. If you find a problem, open an issue with the chapter, the listing file name and the error message.

## Corrections to printed listings

None so far. `chapters/` holds every listing exactly as printed.

## Pieces added that the book does not print

| File | Why |
| --- | --- |
| `meridian/src/meridian/main.py` | The Chapter 2 bundle runs `meridian.main:main`, but the book prints only `scoring.py`. This entry point scores the work orders open at a point in time (default 15 November 2026, when 24 are open; at the end of the Chapter 1 data every order is completed). Change it with `--as-of`. |
| `meridian/resources/work_orders.pipeline.yml` | Chapter 3 builds the pipeline in the UI; this deploys the same SQL with the bundle. |
| `meridian/resources/smoke_test.job.yml`, `meridian/src/smoke_test.py` | The Chapter 16 workflow runs `meridian_smoke_test` after each production deploy; the book doesn't print the job. |
| `meridian/src/pipelines/work_orders.sql` | Chapter 3, Steps 2 to 5, in one file. |
| `meridian/databricks.yml` | Chapter 2's bundle with Chapter 16's production target. The workspace host lines are commented out, so the CLI profile decides; set `service_principal_name` before deploying to prod. |
| `meridian/setup/generate_data.py` | Chapter 1's generator, unchanged except that it takes an optional folder argument for local testing. |
| `meridian/tests/test_data_and_main.py` | Checks the Chapter 1 row counts, the Chapter 3 324-versus-1,000 result and the entry point. |
| `.github/workflows/tests.yml` | Runs the tests on every push. |

**Why the deploy workflow is in `meridian/ci/`:** GitHub runs every file in `.github/workflows/`, and this repository has no Databricks workspace or secrets. Copy `meridian/ci/deploy-prod.yml` to `.github/workflows/` in your own repository, then set the `DATABRICKS_HOST` variable and `DATABRICKS_CLIENT_ID` secret as Chapter 16 describes.

## Not included

- Directory trees, diagrams drawn in text, and sample output (seven text-only blocks).
- Placeholder values stay as printed: `<workspace>`, `<pipeline-id>`, job IDs such as `123`, and the recipient's sharing identifier.

## Fragments

Six listings are parts of a larger statement (for example a single task object from a job definition, or `CREATE TABLE ... (...)`). Each is marked `FRAGMENT` in its header and *fragment* in [`chapters/README.md`](chapters/README.md).

## What has been tested

| Check | Result |
| --- | --- |
| Chapter 1 generator, run locally | 200 / 500 / 3,000 / 20,200 / 1,000 rows, as printed |
| Chapter 3: changes by `seq` versus arrival order | 1,000 versus 324 completed orders, as printed |
| Chapter 2 unit test | passes on PySpark 4.3 |
| Entry point `main.py` | 24 orders open on 15 November 2026, scores capped at 100 |
| Every Python, YAML, JSON and TOML file | parses (fragments excepted) |
| SQL files | parsed with sqlglot's Databricks dialect; the files it cannot read use Databricks-only syntax (`EXPECT`, `OPTIMIZE`, `VACUUM`, `REORG`, `VERSION AS OF`, shares and policies) and were checked by eye |
| `ai_query` model name `system.ai.claude-sonnet-4-5` | matches the current Databricks documentation |

**Not yet run in a Databricks workspace:** the pipelines, jobs, bundle deploys, sharing, federation, ABAC policies, system-table queries and alerts. Report anything that fails with an issue.
