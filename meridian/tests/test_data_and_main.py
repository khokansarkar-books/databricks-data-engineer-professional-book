"""Checks the numbers the book prints, on locally generated data (no Databricks needed)."""
import json, pathlib, subprocess, sys

import pytest
from pyspark.sql import SparkSession, functions as F

from meridian.main import build_orders, score

ROOT = pathlib.Path(__file__).resolve().parents[1]


@pytest.fixture(scope="session")
def spark():
    return SparkSession.builder.master("local[2]").config("spark.sql.shuffle.partitions", "4").getOrCreate()


@pytest.fixture(scope="session")
def landing(tmp_path_factory):
    base = tmp_path_factory.mktemp("landing")
    subprocess.run([sys.executable, str(ROOT / "setup" / "generate_data.py"), str(base)], check=True)
    return base


def test_chapter_1_row_counts(spark, landing):
    expected = {"customers": 200, "equipment": 500, "work_orders_cdc": 3000,
                "telemetry": 20200, "tech_notes": 1000}
    for folder, rows in expected.items():
        fmt = "csv" if folder in ("customers", "equipment") else "json"
        assert spark.read.format(fmt).option("header", True).load(f"{landing}/{folder}").count() == rows, folder


def test_chapter_3_sequence_versus_arrival_order(landing):
    """Applied by seq, all 1,000 orders end completed; last-arrival-wins leaves 324 (Chapter 3)."""
    by_arrival, by_seq = {}, {}
    for n in range(3):
        for line in open(landing / "work_orders_cdc" / f"batch_{n}.json"):
            r = json.loads(line)
            by_arrival[r["order_id"]] = r["status"]
            if r["seq"] > by_seq.get(r["order_id"], (0, ""))[0]:
                by_seq[r["order_id"]] = (r["seq"], r["status"])
    assert sum(s == "completed" for s in by_arrival.values()) == 324
    assert sum(s == "completed" for _, s in by_seq.values()) == 1000


def test_main_scores_orders_open_at_a_point_in_time(spark, landing):
    changes = spark.read.json(f"{landing}/work_orders_cdc")
    equipment = spark.read.option("header", True).option("inferSchema", True).csv(f"{landing}/equipment")
    telemetry = spark.read.json(f"{landing}/telemetry")
    # at the end of the data every order is completed, so nothing is open
    assert score(build_orders(changes, equipment, telemetry, "2026-12-31T00:00:00")).count() == 0
    scored = score(build_orders(changes, equipment, telemetry))   # default: 15 November 2026
    assert scored.count() > 0
    assert scored.where("status = 'completed'").count() == 0
    assert scored.agg(F.max("urgency")).first()[0] <= 100
