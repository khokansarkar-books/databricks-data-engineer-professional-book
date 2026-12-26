# Chapter 1: The Exam, the Study Plan, and a Diagnostic Test
# Section: Set up your lab > Step 3: Check your work
# Listing 3 of the chapter, as printed.

expected = {"customers": 200, "equipment": 500, "work_orders_cdc": 3000,
            "telemetry": 20200, "tech_notes": 1000}

for folder, rows in expected.items():
    fmt = "csv" if folder in ("customers", "equipment") else "json"
    found = spark.read.format(fmt).option("header", True).load(f"{BASE}/{folder}").count()
    print(f"{folder:16} {found:>6} {'OK' if found == rows else 'CHECK'}")
