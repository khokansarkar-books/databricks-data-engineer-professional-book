# Listings by chapter

Every code listing in the book, in the order it appears. Files are named `<chapter>-<listing>-<section>`;
the header of each file names the chapter and section it comes from. Listings marked *fragment* are
parts of a larger statement and do not run on their own.


## Chapter 1: The Exam, the Study Plan, and a Diagnostic Test

| File | Section | |
| --- | --- | --- |
| [`01-01-step-1-create-the-schema-and-volume.sql`](ch01-the-exam-the-study-plan-and-a-diagnostic-test/01-01-step-1-create-the-schema-and-volume.sql) | Set up your lab > Step 1: Create the schema and volume |  |
| [`01-02-step-2-generate-the-data.py`](ch01-the-exam-the-study-plan-and-a-diagnostic-test/01-02-step-2-generate-the-data.py) | Set up your lab > Step 2: Generate the data |  |
| [`01-03-step-3-check-your-work.py`](ch01-the-exam-the-study-plan-and-a-diagnostic-test/01-03-step-3-check-your-work.py) | Set up your lab > Step 3: Check your work |  |

## Chapter 2: Python Projects, Dependencies, and UDFs

| File | Section | |
| --- | --- | --- |
| [`02-01-structure-a-project-for-bundles.sh`](ch02-python-projects-dependencies-and-udfs/02-01-structure-a-project-for-bundles.sh) | Structure a project for bundles |  |
| [`02-02-what-the-bundle-files-contain.yml`](ch02-python-projects-dependencies-and-udfs/02-02-what-the-bundle-files-contain.yml) | Structure a project for bundles > What the bundle files contain |  |
| [`02-03-what-the-bundle-files-contain.yml`](ch02-python-projects-dependencies-and-udfs/02-03-what-the-bundle-files-contain.yml) | Structure a project for bundles > What the bundle files contain |  |
| [`02-04-what-the-bundle-files-contain.toml`](ch02-python-projects-dependencies-and-udfs/02-04-what-the-bundle-files-contain.toml) | Structure a project for bundles > What the bundle files contain |  |
| [`02-05-the-same-logic-two-ways.py`](ch02-python-projects-dependencies-and-udfs/02-05-the-same-logic-two-ways.py) | Choose the right function > The same logic two ways |  |
| [`02-06-unity-catalog-functions.sql`](ch02-python-projects-dependencies-and-udfs/02-06-unity-catalog-functions.sql) | Choose the right function > Unity Catalog functions |  |
| [`02-07-step-1-create-the-project-files.py`](ch02-python-projects-dependencies-and-udfs/02-07-step-1-create-the-project-files.py) | Lab: package the Meridian scoring code > Step 1: Create the project files |  |
| [`02-08-step-2-write-a-test.py`](ch02-python-projects-dependencies-and-udfs/02-08-step-2-write-a-test.py) | Lab: package the Meridian scoring code > Step 2: Write a test |  |
| [`02-09-step-2-write-a-test.py`](ch02-python-projects-dependencies-and-udfs/02-09-step-2-write-a-test.py) | Lab: package the Meridian scoring code > Step 2: Write a test |  |
| [`02-10-step-3-add-pyproject-toml-and-build.toml`](ch02-python-projects-dependencies-and-udfs/02-10-step-3-add-pyproject-toml-and-build.toml) | Lab: package the Meridian scoring code > Step 3: Add pyproject.toml and build |  |
| [`02-11-step-4-publish-the-masking-function.sql`](ch02-python-projects-dependencies-and-udfs/02-11-step-4-publish-the-masking-function.sql) | Lab: package the Meridian scoring code > Step 4: Publish the masking function |  |
| [`02-12-step-4-publish-the-masking-function.sql`](ch02-python-projects-dependencies-and-udfs/02-12-step-4-publish-the-masking-function.sql) | Lab: package the Meridian scoring code > Step 4: Publish the masking function |  |

## Chapter 3: Lakeflow Pipelines and AUTO CDC

| File | Section | |
| --- | --- | --- |
| [`03-01-auto-loader-inside-a-pipeline.sql`](ch03-lakeflow-pipelines-and-auto-cdc/03-01-auto-loader-inside-a-pipeline.sql) | Auto Loader inside a pipeline |  |
| [`03-02-auto-loader-inside-a-pipeline.py`](ch03-lakeflow-pipelines-and-auto-cdc/03-02-auto-loader-inside-a-pipeline.py) | Auto Loader inside a pipeline |  |
| [`03-03-the-syntax.sql`](ch03-lakeflow-pipelines-and-auto-cdc/03-03-the-syntax.sql) | AUTO CDC > The syntax |  |
| [`03-04-the-syntax.py`](ch03-lakeflow-pipelines-and-auto-cdc/03-04-the-syntax.py) | AUTO CDC > The syntax |  |
| [`03-05-step-2-ingest-the-raw-changes.sql`](ch03-lakeflow-pipelines-and-auto-cdc/03-05-step-2-ingest-the-raw-changes.sql) | Lab: bronze to gold for Meridian work orders > Step 2: Ingest the raw changes |  |
| [`03-06-step-3-keep-the-current-state-scd-type-1.sql`](ch03-lakeflow-pipelines-and-auto-cdc/03-06-step-3-keep-the-current-state-scd-type-1.sql) | Lab: bronze to gold for Meridian work orders > Step 3: Keep the current state (SCD Type 1) |  |
| [`03-07-step-4-keep-the-full-history-scd-type-2.sql`](ch03-lakeflow-pipelines-and-auto-cdc/03-07-step-4-keep-the-full-history-scd-type-2.sql) | Lab: bronze to gold for Meridian work orders > Step 4: Keep the full history (SCD Type 2) |  |
| [`03-08-step-5-add-a-gold-answer.sql`](ch03-lakeflow-pipelines-and-auto-cdc/03-08-step-5-add-a-gold-answer.sql) | Lab: bronze to gold for Meridian work orders > Step 5: Add a gold answer |  |
| [`03-09-step-6-run-it-and-check-the-results.sql`](ch03-lakeflow-pipelines-and-auto-cdc/03-09-step-6-run-it-and-check-the-results.sql) | Lab: bronze to gold for Meridian work orders > Step 6: Run it and check the results |  |

## Chapter 4: Stateful Streaming and Exactly-Once Recovery

| File | Section | |
| --- | --- | --- |
| [`04-01-event-time-watermarks-and-late-data.py`](ch04-stateful-streaming-and-exactly-once-recovery/04-01-event-time-watermarks-and-late-data.py) | Event time, watermarks and late data |  |
| [`04-02-common-stateful-operations.py`](ch04-stateful-streaming-and-exactly-once-recovery/04-02-common-stateful-operations.py) | Output modes and stateful operations > Common stateful operations |  |
| [`04-03-common-stateful-operations.py`](ch04-stateful-streaming-and-exactly-once-recovery/04-03-common-stateful-operations.py) | Output modes and stateful operations > Common stateful operations |  |
| [`04-04-foreachbatch.py`](ch04-stateful-streaming-and-exactly-once-recovery/04-04-foreachbatch.py) | Checkpoints and exactly-once recovery > foreachBatch |  |
| [`04-05-step-1-deliver-the-first-half.py`](ch04-stateful-streaming-and-exactly-once-recovery/04-05-step-1-deliver-the-first-half.py) | Lab: deduplicate, count and recover > Step 1: Deliver the first half |  |
| [`04-06-step-2-define-the-stream.py`](ch04-stateful-streaming-and-exactly-once-recovery/04-06-step-2-define-the-stream.py) | Lab: deduplicate, count and recover > Step 2: Define the stream |  |
| [`04-07-step-3-run-deliver-the-rest-run-again.py`](ch04-stateful-streaming-and-exactly-once-recovery/04-07-step-3-run-deliver-the-rest-run-again.py) | Lab: deduplicate, count and recover > Step 3: Run, deliver the rest, run again |  |
| [`04-08-step-3-run-deliver-the-rest-run-again.sql`](ch04-stateful-streaming-and-exactly-once-recovery/04-08-step-3-run-deliver-the-rest-run-again.sql) | Lab: deduplicate, count and recover > Step 3: Run, deliver the rest, run again |  |
| [`04-09-step-4-shorten-the-watermark.py`](ch04-stateful-streaming-and-exactly-once-recovery/04-09-step-4-shorten-the-watermark.py) | Lab: deduplicate, count and recover > Step 4: Shorten the watermark |  |

## Chapter 5: Lakeflow Jobs, Compute, and Testing

| File | Section | |
| --- | --- | --- |
| [`05-01-one-job-three-ways-to-build-it.json`](ch05-lakeflow-jobs-compute-and-testing/05-01-one-job-three-ways-to-build-it.json) | One job, three ways to build it |  |
| [`05-02-task-values.py`](ch05-lakeflow-jobs-compute-and-testing/05-02-task-values.py) | Passing values, branching and looping > Task values |  |
| [`05-03-if-else.json`](ch05-lakeflow-jobs-compute-and-testing/05-03-if-else.json) | Passing values, branching and looping > If/else | fragment |
| [`05-04-for-each.json`](ch05-lakeflow-jobs-compute-and-testing/05-04-for-each.json) | Passing values, branching and looping > For each |  |
| [`05-05-make-code-testable-with-transform.py`](ch05-lakeflow-jobs-compute-and-testing/05-05-make-code-testable-with-transform.py) | Testing data code > Make code testable with transform |  |
| [`05-06-unit-tests.py`](ch05-lakeflow-jobs-compute-and-testing/05-06-unit-tests.py) | Testing data code > Unit tests |  |
| [`05-07-step-1-create-four-small-notebooks.py`](ch05-lakeflow-jobs-compute-and-testing/05-07-step-1-create-four-small-notebooks.py) | Lab: a regional job with a quality gate > Step 1: Create four small notebooks |  |
| [`05-08-step-1-create-four-small-notebooks.py`](ch05-lakeflow-jobs-compute-and-testing/05-08-step-1-create-four-small-notebooks.py) | Lab: a regional job with a quality gate > Step 1: Create four small notebooks |  |
| [`05-09-step-1-create-four-small-notebooks.py`](ch05-lakeflow-jobs-compute-and-testing/05-09-step-1-create-four-small-notebooks.py) | Lab: a regional job with a quality gate > Step 1: Create four small notebooks |  |
| [`05-10-step-4-fail-the-gate-on-purpose.sql`](ch05-lakeflow-jobs-compute-and-testing/05-10-step-4-fail-the-gate-on-purpose.sql) | Lab: a regional job with a quality gate > Step 4: Fail the gate on purpose |  |
| [`05-11-step-5-export-the-job.sh`](ch05-lakeflow-jobs-compute-and-testing/05-11-step-5-export-the-job.sh) | Lab: a regional job with a quality gate > Step 5: Export the job |  |

## Chapter 6: Ingesting Files, Events, and Database Changes

| File | Section | |
| --- | --- | --- |
| [`06-01-files-in-many-formats.py`](ch06-ingesting-files-events-and-database-changes/06-01-files-in-many-formats.py) | Files in many formats |  |
| [`06-02-binary-files.sql`](ch06-ingesting-files-events-and-database-changes/06-02-binary-files.sql) | Files in many formats > Binary files |  |
| [`06-03-message-buses.sql`](ch06-ingesting-files-events-and-database-changes/06-03-message-buses.sql) | Message buses |  |
| [`06-04-message-buses.py`](ch06-ingesting-files-events-and-database-changes/06-04-message-buses.py) | Message buses |  |
| [`06-05-choosing-the-target-format.sql`](ch06-ingesting-files-events-and-database-changes/06-05-choosing-the-target-format.sql) | CDC pipelines with Delta or Iceberg targets > Choosing the target format |  |
| [`06-06-part-a-step-1-start-the-partner-drop.py`](ch06-ingesting-files-events-and-database-changes/06-06-part-a-step-1-start-the-partner-drop.py) | Lab: a partner feed that changes shape > Part A, Step 1: Start the partner drop |  |
| [`06-07-step-2-define-the-ingestion.py`](ch06-ingesting-files-events-and-database-changes/06-07-step-2-define-the-ingestion.py) | Lab: a partner feed that changes shape > Step 2: Define the ingestion |  |
| [`06-08-step-3-the-partner-adds-a-column.py`](ch06-ingesting-files-events-and-database-changes/06-08-step-3-the-partner-adds-a-column.py) | Lab: a partner feed that changes shape > Step 3: The partner adds a column |  |
| [`06-09-step-4-the-partner-sends-a-bad-value.py`](ch06-ingesting-files-events-and-database-changes/06-09-step-4-the-partner-sends-a-bad-value.py) | Lab: a partner feed that changes shape > Step 4: The partner sends a bad value |  |
| [`06-10-step-4-the-partner-sends-a-bad-value.sql`](ch06-ingesting-files-events-and-database-changes/06-10-step-4-the-partner-sends-a-bad-value.sql) | Lab: a partner feed that changes shape > Step 4: The partner sends a bad value |  |
| [`06-11-step-5-list-binary-files.sql`](ch06-ingesting-files-events-and-database-changes/06-11-step-5-list-binary-files.sql) | Lab: a partner feed that changes shape > Step 5: List binary files |  |

## Chapter 7: Sharing and Federating Data

| File | Section | |
| --- | --- | --- |
| [`07-01-the-providers-steps.sql`](ch07-sharing-and-federating-data/07-01-the-providers-steps.sql) | OpenSharing > The provider’s steps |  |
| [`07-02-the-recipients-steps-databricks-to-databricks.sql`](ch07-sharing-and-federating-data/07-02-the-recipients-steps-databricks-to-databricks.sql) | OpenSharing > The recipient’s steps (Databricks-to-Databricks) |  |
| [`07-03-two-objects.sql`](ch07-sharing-and-federating-data/07-03-two-objects.sql) | Lakehouse Federation > Two objects |  |
| [`07-04-part-a-share-a-gold-table.sql`](ch07-sharing-and-federating-data/07-04-part-a-share-a-gold-table.sql) | Lab: share with the supplier, federate with planning > Part A: Share a gold table |  |
| [`07-05-part-a-share-a-gold-table.sql`](ch07-sharing-and-federating-data/07-05-part-a-share-a-gold-table.sql) | Lab: share with the supplier, federate with planning > Part A: Share a gold table |  |
| [`07-06-part-a-share-a-gold-table.py`](ch07-sharing-and-federating-data/07-06-part-a-share-a-gold-table.py) | Lab: share with the supplier, federate with planning > Part A: Share a gold table |  |
| [`07-07-part-a-share-a-gold-table.sql`](ch07-sharing-and-federating-data/07-07-part-a-share-a-gold-table.sql) | Lab: share with the supplier, federate with planning > Part A: Share a gold table |  |
| [`07-08-clean-up.sql`](ch07-sharing-and-federating-data/07-08-clean-up.sql) | Lab: share with the supplier, federate with planning > Clean up |  |

## Chapter 8: Advanced Transformations and VARIANT Data

| File | Section | |
| --- | --- | --- |
| [`08-01-window-functions.sql`](ch08-advanced-transformations-and-variant-data/08-01-window-functions.sql) | Window functions | fragment |
| [`08-02-keeping-the-latest-row-per-key.py`](ch08-advanced-transformations-and-variant-data/08-02-keeping-the-latest-row-per-key.py) | Window functions > Keeping the latest row per key |  |
| [`08-03-multi-level-aggregation.sql`](ch08-advanced-transformations-and-variant-data/08-03-multi-level-aggregation.sql) | Joins and aggregations > Multi-level aggregation |  |
| [`08-04-creating-variant-values.sql`](ch08-advanced-transformations-and-variant-data/08-04-creating-variant-values.sql) | VARIANT > Creating VARIANT values |  |
| [`08-05-exploding-arrays.sql`](ch08-advanced-transformations-and-variant-data/08-05-exploding-arrays.sql) | VARIANT > Exploding arrays |  |
| [`08-06-pull-out-what-you-query-often.sql`](ch08-advanced-transformations-and-variant-data/08-06-pull-out-what-you-query-often.sql) | VARIANT > Pull out what you query often | fragment |
| [`08-07-step-1-load-the-notes-as-variant.sql`](ch08-advanced-transformations-and-variant-data/08-07-step-1-load-the-notes-as-variant.sql) | Lab: technician notes and repeat failures > Step 1: Load the notes as VARIANT |  |
| [`08-08-step-2-read-fields-that-may-be-missing.sql`](ch08-advanced-transformations-and-variant-data/08-08-step-2-read-fields-that-may-be-missing.sql) | Lab: technician notes and repeat failures > Step 2: Read fields that may be missing |  |
| [`08-09-step-3-count-notes-by-shape.sql`](ch08-advanced-transformations-and-variant-data/08-09-step-3-count-notes-by-shape.sql) | Lab: technician notes and repeat failures > Step 3: Count notes by shape |  |
| [`08-10-step-4-explode-the-parts.sql`](ch08-advanced-transformations-and-variant-data/08-10-step-4-explode-the-parts.sql) | Lab: technician notes and repeat failures > Step 4: Explode the parts |  |
| [`08-11-step-5-make-the-join-mistake.sql`](ch08-advanced-transformations-and-variant-data/08-11-step-5-make-the-join-mistake.sql) | Lab: technician notes and repeat failures > Step 5: Make the join mistake |  |
| [`08-12-step-6-answer-the-top-two-machines-by-leaks.sql`](ch08-advanced-transformations-and-variant-data/08-12-step-6-answer-the-top-two-machines-by-leaks.sql) | Lab: technician notes and repeat failures > Step 6: Answer “the top two machines by leaks” |  |

## Chapter 9: AI Functions and Data Quality

| File | Section | |
| --- | --- | --- |
| [`09-01-ai-functions.sql`](ch09-ai-functions-and-data-quality/09-01-ai-functions.sql) | AI functions |  |
| [`09-02-ai-functions-in-pipelines.sql`](ch09-ai-functions-and-data-quality/09-02-ai-functions-in-pipelines.sql) | AI functions in pipelines |  |
| [`09-03-ai-functions-in-pipelines.sql`](ch09-ai-functions-and-data-quality/09-03-ai-functions-in-pipelines.sql) | AI functions in pipelines | fragment |
| [`09-04-expectations.sql`](ch09-ai-functions-and-data-quality/09-04-expectations.sql) | Expectations |  |
| [`09-05-expectations.py`](ch09-ai-functions-and-data-quality/09-05-expectations.py) | Expectations |  |
| [`09-06-quarantine-and-quality-over-time.sql`](ch09-ai-functions-and-data-quality/09-06-quarantine-and-quality-over-time.sql) | Quarantine and quality over time |  |
| [`09-07-part-a-classify-root-causes.sql`](ch09-ai-functions-and-data-quality/09-07-part-a-classify-root-causes.sql) | Lab: classify the notes, quarantine the gaps > Part A: Classify root causes |  |
| [`09-08-part-a-classify-root-causes.sql`](ch09-ai-functions-and-data-quality/09-08-part-a-classify-root-causes.sql) | Lab: classify the notes, quarantine the gaps > Part A: Classify root causes |  |
| [`09-09-part-b-quarantine-work-orders-without-equipment.sql`](ch09-ai-functions-and-data-quality/09-09-part-b-quarantine-work-orders-without-equipment.sql) | Lab: classify the notes, quarantine the gaps > Part B: Quarantine work orders without equipment |  |
| [`09-10-part-b-quarantine-work-orders-without-equipment.sql`](ch09-ai-functions-and-data-quality/09-10-part-b-quarantine-work-orders-without-equipment.sql) | Lab: classify the notes, quarantine the gaps > Part B: Quarantine work orders without equipment |  |

## Chapter 10: Data Modeling for the Lakehouse

| File | Section | |
| --- | --- | --- |
| [`10-01-align-clustering-to-access-patterns.sql`](ch10-data-modeling-for-the-lakehouse/10-01-align-clustering-to-access-patterns.sql) | Physical layout > Align clustering to access patterns | fragment |
| [`10-02-materialized-views-for-pre-aggregation.sql`](ch10-data-modeling-for-the-lakehouse/10-02-materialized-views-for-pre-aggregation.sql) | Materialized views for pre-aggregation |  |
| [`10-03-defining-one.sql`](ch10-data-modeling-for-the-lakehouse/10-03-defining-one.sql) | Metric views > Defining one |  |
| [`10-04-querying-one.sql`](ch10-data-modeling-for-the-lakehouse/10-04-querying-one.sql) | Metric views > Querying one |  |
| [`10-05-step-1-build-the-dimensions.sql`](ch10-data-modeling-for-the-lakehouse/10-05-step-1-build-the-dimensions.sql) | Lab: a star schema and one first-time fix rate > Step 1: Build the dimensions |  |
| [`10-06-step-2-build-the-fact-table.sql`](ch10-data-modeling-for-the-lakehouse/10-06-step-2-build-the-fact-table.sql) | Lab: a star schema and one first-time fix rate > Step 2: Build the fact table |  |
| [`10-07-step-3-reproduce-the-three-answers.sql`](ch10-data-modeling-for-the-lakehouse/10-07-step-3-reproduce-the-three-answers.sql) | Lab: a star schema and one first-time fix rate > Step 3: Reproduce the three answers |  |
| [`10-08-step-4-publish-the-metric-view.sql`](ch10-data-modeling-for-the-lakehouse/10-08-step-4-publish-the-metric-view.sql) | Lab: a star schema and one first-time fix rate > Step 4: Publish the metric view |  |

## Chapter 11: Table Layout, Maintenance, and Change Data Feed

| File | Section | |
| --- | --- | --- |
| [`11-01-managed-tables-and-predictive-optimization.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-01-managed-tables-and-predictive-optimization.sql) | Managed tables and predictive optimization |  |
| [`11-02-picking-clustering-keys.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-02-picking-clustering-keys.sql) | Choosing a layout > Picking clustering keys | fragment |
| [`11-03-how-deletion-vectors-help.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-03-how-deletion-vectors-help.sql) | Deletion vectors, OPTIMIZE and VACUUM > How deletion vectors help |  |
| [`11-04-reading-changes.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-04-reading-changes.sql) | Change Data Feed > Reading changes |  |
| [`11-05-reading-changes.py`](ch11-table-layout-maintenance-and-change-data-feed/11-05-reading-changes.py) | Change Data Feed > Reading changes |  |
| [`11-06-turning-it-on-legacy-and-automatic.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-06-turning-it-on-legacy-and-automatic.sql) | Change Data Feed > Turning it on: legacy and automatic |  |
| [`11-07-part-a-bad-layout-versus-clustering.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-07-part-a-bad-layout-versus-clustering.sql) | Lab: fix the telemetry table, then follow the changes > Part A: Bad layout versus clustering |  |
| [`11-08-part-a-bad-layout-versus-clustering.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-08-part-a-bad-layout-versus-clustering.sql) | Lab: fix the telemetry table, then follow the changes > Part A: Bad layout versus clustering |  |
| [`11-09-part-a-bad-layout-versus-clustering.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-09-part-a-bad-layout-versus-clustering.sql) | Lab: fix the telemetry table, then follow the changes > Part A: Bad layout versus clustering |  |
| [`11-10-part-a-bad-layout-versus-clustering.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-10-part-a-bad-layout-versus-clustering.sql) | Lab: fix the telemetry table, then follow the changes > Part A: Bad layout versus clustering |  |
| [`11-11-part-b-deletion-vectors-and-change-data-feed.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-11-part-b-deletion-vectors-and-change-data-feed.sql) | Lab: fix the telemetry table, then follow the changes > Part B: Deletion vectors and Change Data Feed |  |
| [`11-12-part-b-deletion-vectors-and-change-data-feed.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-12-part-b-deletion-vectors-and-change-data-feed.sql) | Lab: fix the telemetry table, then follow the changes > Part B: Deletion vectors and Change Data Feed |  |
| [`11-13-part-b-deletion-vectors-and-change-data-feed.sql`](ch11-table-layout-maintenance-and-change-data-feed/11-13-part-b-deletion-vectors-and-change-data-feed.sql) | Lab: fix the telemetry table, then follow the changes > Part B: Deletion vectors and Change Data Feed |  |

## Chapter 12: Query Tuning and Caching

| File | Section | |
| --- | --- | --- |
| [`12-01-join-strategies.sql`](ch12-query-tuning-and-caching/12-01-join-strategies.sql) | Joins, shuffle, skew and spill > Join strategies |  |
| [`12-02-join-strategies.py`](ch12-query-tuning-and-caching/12-02-join-strategies.py) | Joins, shuffle, skew and spill > Join strategies |  |
| [`12-03-query-1-the-filter-that-skips-nothing.sql`](ch12-query-tuning-and-caching/12-03-query-1-the-filter-that-skips-nothing.sql) | Lab: four slow queries > Query 1: The filter that skips nothing |  |
| [`12-04-query-1-the-filter-that-skips-nothing.sql`](ch12-query-tuning-and-caching/12-04-query-1-the-filter-that-skips-nothing.sql) | Lab: four slow queries > Query 1: The filter that skips nothing |  |
| [`12-05-query-2-the-join-that-shuffles.sql`](ch12-query-tuning-and-caching/12-05-query-2-the-join-that-shuffles.sql) | Lab: four slow queries > Query 2: The join that shuffles |  |
| [`12-06-query-2-the-join-that-shuffles.sql`](ch12-query-tuning-and-caching/12-06-query-2-the-join-that-shuffles.sql) | Lab: four slow queries > Query 2: The join that shuffles |  |
| [`12-07-query-3-the-skewed-key.sql`](ch12-query-tuning-and-caching/12-07-query-3-the-skewed-key.sql) | Lab: four slow queries > Query 3: The skewed key |  |
| [`12-08-query-4-the-cache.sql`](ch12-query-tuning-and-caching/12-08-query-4-the-cache.sql) | Lab: four slow queries > Query 4: The cache |  |

## Chapter 13: Unity Catalog Permissions and Metadata

| File | Section | |
| --- | --- | --- |
| [`13-01-two-rules-that-answer-most-questions.sql`](ch13-unity-catalog-permissions-and-metadata/13-01-two-rules-that-answer-most-questions.sql) | The hierarchy and inheritance > Two rules that answer most questions |  |
| [`13-02-ownership.sql`](ch13-unity-catalog-permissions-and-metadata/13-02-ownership.sql) | Privileges, ownership and MANAGE > Ownership |  |
| [`13-03-seeing-and-checking-grants.sql`](ch13-unity-catalog-permissions-and-metadata/13-03-seeing-and-checking-grants.sql) | Privileges, ownership and MANAGE > Seeing and checking grants |  |
| [`13-04-comments.sql`](ch13-unity-catalog-permissions-and-metadata/13-04-comments.sql) | Tags and comments > Comments |  |
| [`13-05-tags.sql`](ch13-unity-catalog-permissions-and-metadata/13-05-tags.sql) | Tags and comments > Tags |  |
| [`13-06-finding-tagged-data.sql`](ch13-unity-catalog-permissions-and-metadata/13-06-finding-tagged-data.sql) | Tags and comments > Finding tagged data |  |
| [`13-07-step-3-grant.sql`](ch13-unity-catalog-permissions-and-metadata/13-07-step-3-grant.sql) | Lab: roles for Meridian > Step 3: Grant |  |
| [`13-08-step-4-check-inheritance.sql`](ch13-unity-catalog-permissions-and-metadata/13-08-step-4-check-inheritance.sql) | Lab: roles for Meridian > Step 4: Check inheritance |  |
| [`13-09-step-5-tag-and-comment.sql`](ch13-unity-catalog-permissions-and-metadata/13-09-step-5-tag-and-comment.sql) | Lab: roles for Meridian > Step 5: Tag and comment |  |
| [`13-10-step-6-offboard-the-contractor.sql`](ch13-unity-catalog-permissions-and-metadata/13-10-step-6-offboard-the-contractor.sql) | Lab: roles for Meridian > Step 6: Offboard the contractor |  |

## Chapter 14: ABAC, PII Protection, and Data Erasure

| File | Section | |
| --- | --- | --- |
| [`14-01-per-table-filters-and-masks.sql`](ch14-abac-pii-protection-and-data-erasure/14-01-per-table-filters-and-masks.sql) | Row filters and column masks > Per-table filters and masks |  |
| [`14-02-abac-policies-with-governed-tags.sql`](ch14-abac-pii-protection-and-data-erasure/14-02-abac-policies-with-governed-tags.sql) | Row filters and column masks > ABAC policies with governed tags |  |
| [`14-03-abac-policies-with-governed-tags.sql`](ch14-abac-pii-protection-and-data-erasure/14-03-abac-policies-with-governed-tags.sql) | Row filters and column masks > ABAC policies with governed tags |  |
| [`14-04-abac-policies-with-governed-tags.sql`](ch14-abac-pii-protection-and-data-erasure/14-04-abac-policies-with-governed-tags.sql) | Row filters and column masks > ABAC policies with governed tags |  |
| [`14-05-why-a-plain-hash-is-not-anonymization.sql`](ch14-abac-pii-protection-and-data-erasure/14-05-why-a-plain-hash-is-not-anonymization.sql) | Anonymization and pseudonymization > Why a plain hash is not anonymization |  |
| [`14-06-why-a-plain-hash-is-not-anonymization.py`](ch14-abac-pii-protection-and-data-erasure/14-06-why-a-plain-hash-is-not-anonymization.py) | Anonymization and pseudonymization > Why a plain hash is not anonymization |  |
| [`14-07-pii-in-batch-and-streaming-pipelines.sql`](ch14-abac-pii-protection-and-data-erasure/14-07-pii-in-batch-and-streaming-pipelines.sql) | PII in batch and streaming pipelines |  |
| [`14-08-step-1-delete-in-the-source-layer.sql`](ch14-abac-pii-protection-and-data-erasure/14-08-step-1-delete-in-the-source-layer.sql) | Deleting data for good > Step 1: delete in the source layer |  |
| [`14-09-step-1-delete-in-the-source-layer.sql`](ch14-abac-pii-protection-and-data-erasure/14-09-step-1-delete-in-the-source-layer.sql) | Deleting data for good > Step 1: delete in the source layer |  |
| [`14-10-step-2-propagate-downstream.py`](ch14-abac-pii-protection-and-data-erasure/14-10-step-2-propagate-downstream.py) | Deleting data for good > Step 2: propagate downstream |  |
| [`14-11-step-3-purge-and-vacuum.sql`](ch14-abac-pii-protection-and-data-erasure/14-11-step-3-purge-and-vacuum.sql) | Deleting data for good > Step 3: purge and vacuum |  |
| [`14-12-auto-time-to-live.py`](ch14-abac-pii-protection-and-data-erasure/14-12-auto-time-to-live.py) | Deleting data for good > Auto time-to-live |  |
| [`14-13-part-a-a-per-table-mask.sql`](ch14-abac-pii-protection-and-data-erasure/14-13-part-a-a-per-table-mask.sql) | Lab: one ABAC policy and one erasure request > Part A: a per-table mask |  |
| [`14-14-part-a-a-per-table-mask.sql`](ch14-abac-pii-protection-and-data-erasure/14-14-part-a-a-per-table-mask.sql) | Lab: one ABAC policy and one erasure request > Part A: a per-table mask |  |
| [`14-15-part-b-an-abac-policy-for-every-pii-email-column.sql`](ch14-abac-pii-protection-and-data-erasure/14-15-part-b-an-abac-policy-for-every-pii-email-column.sql) | Lab: one ABAC policy and one erasure request > Part B: an ABAC policy for every `pii=email` column |  |
| [`14-16-part-b-an-abac-policy-for-every-pii-email-column.sql`](ch14-abac-pii-protection-and-data-erasure/14-16-part-b-an-abac-policy-for-every-pii-email-column.sql) | Lab: one ABAC policy and one erasure request > Part B: an ABAC policy for every `pii=email` column |  |
| [`14-17-part-c-a-pseudonymized-gold-table.sql`](ch14-abac-pii-protection-and-data-erasure/14-17-part-c-a-pseudonymized-gold-table.sql) | Lab: one ABAC policy and one erasure request > Part C: a pseudonymized gold table |  |
| [`14-18-part-d-erase-customer-17.sql`](ch14-abac-pii-protection-and-data-erasure/14-18-part-d-erase-customer-17.sql) | Lab: one ABAC policy and one erasure request > Part D: erase customer 17 |  |
| [`14-19-clean-up.sql`](ch14-abac-pii-protection-and-data-erasure/14-19-clean-up.sql) | Lab: one ABAC policy and one erasure request > Clean up |  |

## Chapter 15: Monitoring and Alerting

| File | Section | |
| --- | --- | --- |
| [`15-01-three-things-that-trip-people-up.sql`](ch15-monitoring-and-alerting/15-01-three-things-that-trip-people-up.sql) | System tables > Three things that trip people up |  |
| [`15-02-three-things-that-trip-people-up.sql`](ch15-monitoring-and-alerting/15-02-three-things-that-trip-people-up.sql) | System tables > Three things that trip people up |  |
| [`15-03-three-things-that-trip-people-up.sql`](ch15-monitoring-and-alerting/15-03-three-things-that-trip-people-up.sql) | System tables > Three things that trip people up |  |
| [`15-04-monitoring-from-code-rest-api-cli-and-sdk.sh`](ch15-monitoring-and-alerting/15-04-monitoring-from-code-rest-api-cli-and-sdk.sh) | Watching jobs: the Jobs UI and the Jobs API > Monitoring from code: REST API, CLI and SDK |  |
| [`15-05-monitoring-from-code-rest-api-cli-and-sdk.sh`](ch15-monitoring-and-alerting/15-05-monitoring-from-code-rest-api-cli-and-sdk.sh) | Watching jobs: the Jobs UI and the Jobs API > Monitoring from code: REST API, CLI and SDK |  |
| [`15-06-monitoring-from-code-rest-api-cli-and-sdk.py`](ch15-monitoring-and-alerting/15-06-monitoring-from-code-rest-api-cli-and-sdk.py) | Watching jobs: the Jobs UI and the Jobs API > Monitoring from code: REST API, CLI and SDK |  |
| [`15-07-pipeline-event-logs.sql`](ch15-monitoring-and-alerting/15-07-pipeline-event-logs.sql) | Pipeline event logs |  |
| [`15-08-expectation-results.sql`](ch15-monitoring-and-alerting/15-08-expectation-results.sql) | Pipeline event logs > Expectation results |  |
| [`15-09-expectation-results.sql`](ch15-monitoring-and-alerting/15-09-expectation-results.sql) | Pipeline event logs > Expectation results |  |
| [`15-10-monitoring-structured-streaming.py`](ch15-monitoring-and-alerting/15-10-monitoring-structured-streaming.py) | Monitoring Structured Streaming |  |
| [`15-11-part-a-job-health-from-system-tables.sql`](ch15-monitoring-and-alerting/15-11-part-a-job-health-from-system-tables.sql) | Lab: wire Meridian's signals to a person > Part A: job health from system tables |  |
| [`15-12-part-d-a-sql-alert-on-a-business-metric.sql`](ch15-monitoring-and-alerting/15-12-part-d-a-sql-alert-on-a-business-metric.sql) | Lab: wire Meridian's signals to a person > Part D: a SQL alert on a business metric |  |

## Chapter 16: Debugging, Bundles, and CI/CD

| File | Section | |
| --- | --- | --- |
| [`16-01-classify-the-error.sql`](ch16-debugging-bundles-and-ci-cd/16-01-classify-the-error.sql) | Reading a failure > Classify the error |  |
| [`16-02-repairing-runs.sh`](ch16-debugging-bundles-and-ci-cd/16-02-repairing-runs.sh) | Repairing runs |  |
| [`16-03-parameters.py`](ch16-debugging-bundles-and-ci-cd/16-03-parameters.py) | Parameters |  |
| [`16-04-deploying-with-bundles.yml`](ch16-debugging-bundles-and-ci-cd/16-04-deploying-with-bundles.yml) | Deploying with bundles |  |
| [`16-05-deploy-prod-workflow.yml`](ch16-debugging-bundles-and-ci-cd/16-05-deploy-prod-workflow.yml) | CI/CD with Git > A GitHub Actions workflow |  |
| [`16-06-part-a-cause-a-failure.sql`](ch16-debugging-bundles-and-ci-cd/16-06-part-a-cause-a-failure.sql) | Lab: break, repair and redeploy the nightly job > Part A: cause a failure |  |
| [`16-07-part-a-cause-a-failure.sh`](ch16-debugging-bundles-and-ci-cd/16-07-part-a-cause-a-failure.sh) | Lab: break, repair and redeploy the nightly job > Part A: cause a failure |  |
| [`16-08-part-b-diagnose.sql`](ch16-debugging-bundles-and-ci-cd/16-08-part-b-diagnose.sql) | Lab: break, repair and redeploy the nightly job > Part B: diagnose |  |
| [`16-09-part-c-fix-and-repair.py`](ch16-debugging-bundles-and-ci-cd/16-09-part-c-fix-and-repair.py) | Lab: break, repair and redeploy the nightly job > Part C: fix and repair |  |
| [`16-10-clean-up.sh`](ch16-debugging-bundles-and-ci-cd/16-10-clean-up.sh) | Lab: break, repair and redeploy the nightly job > Clean up |  |

## Chapter 17: Capstone and Exam-Day Strategy

| File | Section | |
| --- | --- | --- |
| [`17-01-capstone-lab-run-the-checklist.py`](ch17-capstone-and-exam-day-strategy/17-01-capstone-lab-run-the-checklist.py) | The capstone: Central goes live > Capstone lab: run the checklist |  |

## Appendix C: Syntax Quick Reference

| File | Section | |
| --- | --- | --- |
| [`C-01-lakeflow-pipelines-sql.sql`](appendix-c-syntax-quick-reference/C-01-lakeflow-pipelines-sql.sql) | Appendix C: Syntax quick reference > Lakeflow pipelines (SQL) |  |
| [`C-02-lakeflow-pipelines-python.py`](appendix-c-syntax-quick-reference/C-02-lakeflow-pipelines-python.py) | Appendix C: Syntax quick reference > Lakeflow pipelines (Python) |  |
| [`C-03-structured-streaming.py`](appendix-c-syntax-quick-reference/C-03-structured-streaming.py) | Appendix C: Syntax quick reference > Structured Streaming |  |
| [`C-04-sql-patterns.sql`](appendix-c-syntax-quick-reference/C-04-sql-patterns.sql) | Appendix C: Syntax quick reference > SQL patterns |  |
| [`C-05-unity-catalog-security.sql`](appendix-c-syntax-quick-reference/C-05-unity-catalog-security.sql) | Appendix C: Syntax quick reference > Unity Catalog security |  |
| [`C-06-system-tables.sql`](appendix-c-syntax-quick-reference/C-06-system-tables.sql) | Appendix C: Syntax quick reference > System tables |  |
| [`C-07-cli-and-sdk.sh`](appendix-c-syntax-quick-reference/C-07-cli-and-sdk.sh) | Appendix C: Syntax quick reference > CLI and SDK |  |
| [`C-08-cli-and-sdk.py`](appendix-c-syntax-quick-reference/C-08-cli-and-sdk.py) | Appendix C: Syntax quick reference > CLI and SDK |  |
| [`C-09-bundle-yaml.yml`](appendix-c-syntax-quick-reference/C-09-bundle-yaml.yml) | Appendix C: Syntax quick reference > Bundle YAML |  |
