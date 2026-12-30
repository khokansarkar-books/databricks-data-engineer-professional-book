<p align="center">
  <a href="https://www.amazon.com/dp/B0HW61BS88"><img src="docs/images/cover.jpg" width="240" alt="Databricks Certified Data Engineer Professional Study Guide cover"></a>
</p>

<h1 align="center">Databricks Certified Data Engineer Professional Study Guide</h1>
<p align="center"><b>Production-grade labs, exam traps and two full practice exams</b></p>
<p align="center">Companion code for the book by <b>Khokan Sarkar</b><br>
January 2027 Edition · The Databricks Certification Series</p>

<p align="center"><b>Buy the book on Amazon:</b> <a href="https://www.amazon.com/dp/B0HW61BS88">Kindle</a> · <a href="https://www.amazon.com/dp/B0HXZ54TZB">Paperback</a> · <a href="https://www.amazon.com/dp/B0HXZBK617">Hardcover (full colour)</a></p>

---

## About the book

The Professional exam describes a production problem and asks which change fixes it. This study guide follows the exam guide dated 9 October 2026, all nine sections and 45 objectives, and teaches each one through the decision the exam asks you to make. Every lab builds on one platform for Meridian Field Services, a fictional equipment-maintenance company with streaming sensor telemetry, work orders captured from PostgreSQL, JSON technician notes and customer records full of personal data.

## What you will build

- A **tested Python package** and a **Declarative Automation Bundle** with dev and prod targets (Chapter 2)
- A **Lakeflow pipeline** that applies out-of-order changes with **AUTO CDC** into SCD Type 1 and Type 2 tables (Chapter 3)
- **Stateful streaming** with watermarks and exactly-once recovery (Chapter 4)
- **Jobs** with task values, If/else and For each, plus unit tests (Chapter 5)
- **Ingestion** from files, message buses and databases; **sharing** and **federation** (Chapters 6 and 7)
- **VARIANT** parsing, AI functions and expectations with a quarantine table (Chapters 8 and 9)
- A **star schema** and a **metric view**; liquid clustering, deletion vectors and the change data feed (Chapters 10 to 12)
- **Unity Catalog** roles, **ABAC** policies, pseudonymization and **erasure** (Chapters 13 and 14)
- **Monitoring** with system tables, event logs and alerts, and **CI/CD** with GitHub Actions (Chapters 15 and 16)

<p align="center">
  <img src="docs/images/figure-1-3-meridian-platform.png" width="760" alt="The Meridian platform"><br>
  <i>Figure 1.3: The Meridian platform you build across the book</i>
</p>
<p align="center">
  <img src="docs/images/figure-3-3-auto-cdc-sequence.png" width="760" alt="AUTO CDC applies changes by sequence"><br>
  <i>Figure 3.3: AUTO CDC applies changes in sequence order, not arrival order</i>
</p>
<p align="center">
  <img src="docs/images/figure-17-1-capstone-design.png" width="760" alt="The capstone design"><br>
  <i>Figure 17.1: The capstone design on one page</i>
</p>

<p align="center"><b>Buy the book on Amazon:</b> <a href="https://www.amazon.com/dp/B0HW61BS88">Kindle</a> · <a href="https://www.amazon.com/dp/B0HXZ54TZB">Paperback</a> · <a href="https://www.amazon.com/dp/B0HXZBK617">Hardcover (full colour)</a></p>

---

## What is in this repository

| Folder | What it holds |
| --- | --- |
| [`chapters/`](chapters/README.md) | Every listing in the book (175), as printed, one file each, named by chapter, listing and section |
| [`meridian/`](meridian/) | The Meridian project assembled from the listings: setup scripts, the scoring package, the work-order pipeline, the bundle and its tests |
| [`ERRATA.md`](ERRATA.md) | Corrections, pieces added that the book doesn't print, and what has and hasn't been tested |

## Requirements

- **Databricks Free Edition** (or any workspace with Unity Catalog and serverless compute). The book marks the few labs that need a paid workspace.
- **Databricks CLI** (a recent version), for the bundle: `databricks auth login`
- For the local tests only: Python 3.11+ and Java 17 (`pip install -r meridian/requirements-dev.txt`)

## Run it

**1. Set up the data (Chapter 1).** In a notebook, run [`meridian/setup/create_schema.sql`](meridian/setup/create_schema.sql), then [`meridian/setup/generate_data.py`](meridian/setup/generate_data.py), then [`meridian/setup/check_data.py`](meridian/setup/check_data.py).

**2. Deploy the bundle (Chapters 2, 3 and 16).** From the `meridian/` folder:

```bash
databricks bundle validate
databricks bundle deploy -t dev
databricks bundle run -t dev work_orders     # the Chapter 3 pipeline
databricks bundle run -t dev score_orders    # the Chapter 2 scoring job
```

**3. Follow the chapters.** Open the matching folder in [`chapters/`](chapters/README.md) as you read. Most listings run in a notebook attached to serverless compute, against the `workspace.meridian` schema.

**Run the tests locally (no Databricks needed):**

```bash
cd meridian
pip install -r requirements-dev.txt
python -m pytest -q tests
```

## Expected results

| Check | Result |
| --- | --- |
| `setup/check_data.py` | customers 200, equipment 500, work_orders_cdc 3000, telemetry 20200, tech_notes 1000, all OK |
| `work_orders_current` by status | 1,000 completed (applied by `seq`; last-arrival-wins would leave only 324) |
| `score_orders` job | 24 work orders open on 15 November 2026, scored 0 to 100, in `workspace.meridian.open_order_urgency` |
| Local tests | `4 passed` |

## Clean up

```bash
databricks bundle destroy -t dev
```

Then drop the schema when you finish the book: `DROP SCHEMA workspace.meridian CASCADE;`

## On the website

- [Posts from this book](https://khokansarkar-books.github.io/books/databricks-data-engineer-professional/#posts): short, practical fixes for real problems
- [Free practice exam](https://khokansarkar-books.github.io/practice/databricks-data-engineer-professional/): 150 original questions, timed or by section

## Also in The Databricks Certification Series

- **Databricks Certified Data Engineer Associate Study Guide** (book 1): [Kindle](https://www.amazon.com/dp/B0HXZYB9PG) · [Paperback](https://www.amazon.com/dp/B0HXZSMWW3) · [Hardcover](https://www.amazon.com/dp/B0HXZHKGJ9) · [companion code](https://github.com/khokansarkar-books/databricks-data-engineer-associate-book)
- **Databricks Certified Data Engineer Professional Study Guide** (book 2, this repo): [Kindle](https://www.amazon.com/dp/B0HW61BS88) · [Paperback](https://www.amazon.com/dp/B0HXZ54TZB) · [Hardcover](https://www.amazon.com/dp/B0HXZBK617)
- More titles: [Khokan Sarkar's Databricks books on Amazon](https://www.amazon.com/s?k=Khokan+Sarkar+Databricks)

## Licence

The code is under the [MIT licence](LICENSE). The book's text, diagrams and cover, and everything in `docs/images`, are copyright Khokan Sarkar, all rights reserved.

Databricks is a trademark of its owner. This is an independent project, not affiliated with or endorsed by Databricks.
