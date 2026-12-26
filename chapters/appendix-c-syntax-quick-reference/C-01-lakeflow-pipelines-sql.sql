-- Appendix C: Syntax Quick Reference
-- Section: Appendix C: Syntax quick reference > Lakeflow pipelines (SQL)
-- Listing 1 of the chapter, as printed.

-- Streaming table from files (Auto Loader)
CREATE OR REFRESH STREAMING TABLE customers_bronze
AS SELECT * FROM STREAM read_files('/Volumes/workspace/meridian/landing/customers', format => 'csv');

-- Materialized view
CREATE OR REFRESH MATERIALIZED VIEW region_summary
AS SELECT region, count(*) AS customers FROM customers_silver GROUP BY region;

-- Expectations
CONSTRAINT valid_order EXPECT (order_id IS NOT NULL) ON VIOLATION DROP ROW

-- AUTO CDC, SCD Type 2
CREATE OR REFRESH STREAMING TABLE work_orders_history;
CREATE FLOW work_orders_cdc AS AUTO CDC INTO work_orders_history
FROM STREAM(work_orders_raw)
KEYS (order_id)
APPLY AS DELETE WHEN operation = 'DELETE'
SEQUENCE BY seq
COLUMNS * EXCEPT (operation, seq)
STORED AS SCD TYPE 2;
