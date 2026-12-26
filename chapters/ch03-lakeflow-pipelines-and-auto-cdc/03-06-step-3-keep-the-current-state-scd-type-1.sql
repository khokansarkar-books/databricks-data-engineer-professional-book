-- Chapter 3: Lakeflow Pipelines and AUTO CDC
-- Section: Lab: bronze to gold for Meridian work orders > Step 3: Keep the current state (SCD Type 1)
-- Listing 6 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE work_orders_current;

CREATE FLOW work_orders_current_cdc AS AUTO CDC INTO work_orders_current
FROM stream(work_orders_bronze)
KEYS (order_id)
SEQUENCE BY seq
COLUMNS * EXCEPT (op, seq)
STORED AS SCD TYPE 1;
