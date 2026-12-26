-- Chapter 10: Data Modeling for the Lakehouse
-- Section: Metric views > Defining one
-- Listing 3 of the chapter, as printed.

CREATE OR REPLACE VIEW workspace.meridian.service_metrics
WITH METRICS
LANGUAGE YAML
AS $$
version: 1.1
comment: Service operations metrics for Meridian
source: workspace.meridian.fact_work_order
joins:
  - name: customer
    source: workspace.meridian.dim_customer
    'on': source.customer_id = customer.customer_id
  - name: equipment
    source: workspace.meridian.dim_equipment
    'on': source.equipment_id = equipment.equipment_id
dimensions:
  - name: Region
    expr: customer.region
  - name: Model
    expr: equipment.model
  - name: Completed Month
    expr: date_trunc('MONTH', completed_date)
measures:
  - name: Orders
    expr: count(1)
  - name: First-Time Fixes
    expr: sum(first_time_fix)
  - name: First-Time Fix Rate
    expr: sum(first_time_fix) / count(1)
$$;
