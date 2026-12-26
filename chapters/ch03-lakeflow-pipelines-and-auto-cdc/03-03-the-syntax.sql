-- Chapter 3: Lakeflow Pipelines and AUTO CDC
-- Section: AUTO CDC > The syntax
-- Listing 3 of the chapter, as printed.

CREATE OR REFRESH STREAMING TABLE work_orders_current;

CREATE FLOW work_orders_current_cdc AS AUTO CDC INTO work_orders_current
FROM stream(work_orders_bronze)
KEYS (order_id)
APPLY AS DELETE WHEN op = 'DELETE'
SEQUENCE BY seq
COLUMNS * EXCEPT (op, seq)
STORED AS SCD TYPE 1;
