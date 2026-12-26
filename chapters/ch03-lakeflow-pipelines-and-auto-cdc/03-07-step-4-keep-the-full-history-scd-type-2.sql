-- Chapter 3: Lakeflow Pipelines and AUTO CDC
-- Section: Lab: bronze to gold for Meridian work orders > Step 4: Keep the full history (SCD Type 2)
-- Listing 7 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE work_orders_history;

CREATE FLOW work_orders_history_cdc AS AUTO CDC INTO work_orders_history
FROM stream(work_orders_bronze)
KEYS (order_id)
SEQUENCE BY seq
COLUMNS * EXCEPT (op)
STORED AS SCD TYPE 2;
