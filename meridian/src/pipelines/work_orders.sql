-- Chapter 3 lab: bronze to gold for Meridian work orders (Steps 2 to 5)
-- Deployed as the work_orders pipeline by resources/work_orders.pipeline.yml

CREATE OR REFRESH STREAMING TABLE work_orders_bronze
COMMENT 'Raw work order changes, as captured from PostgreSQL'
AS SELECT order_id, equipment_id, status, technician_id, op, seq, changed_at
FROM STREAM read_files(
  '/Volumes/workspace/meridian/landing/work_orders_cdc',
  format => 'json');

CREATE OR REFRESH STREAMING TABLE work_orders_current;

CREATE FLOW work_orders_current_cdc AS AUTO CDC INTO work_orders_current
FROM stream(work_orders_bronze)
KEYS (order_id)
SEQUENCE BY seq
COLUMNS * EXCEPT (op, seq)
STORED AS SCD TYPE 1;

CREATE OR REFRESH STREAMING TABLE work_orders_history;

CREATE FLOW work_orders_history_cdc AS AUTO CDC INTO work_orders_history
FROM stream(work_orders_bronze)
KEYS (order_id)
SEQUENCE BY seq
COLUMNS * EXCEPT (op)
STORED AS SCD TYPE 2;

CREATE OR REFRESH MATERIALIZED VIEW completed_orders_by_model
COMMENT 'Completed work orders per equipment model'
AS SELECT e.model, count(*) AS completed_orders
FROM work_orders_current w
JOIN read_files('/Volumes/workspace/meridian/landing/equipment',
                format => 'csv', header => true) e
  ON w.equipment_id = e.equipment_id
WHERE w.status = 'completed'
GROUP BY e.model;
