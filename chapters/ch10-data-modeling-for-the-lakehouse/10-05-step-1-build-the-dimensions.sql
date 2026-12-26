-- Chapter 10: Data Modeling for the Lakehouse
-- Section: Lab: a star schema and one first-time fix rate > Step 1: Build the dimensions
-- Listing 5 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.dim_customer
CLUSTER BY (region) AS
SELECT customer_id, name, email, phone, region  -- Chapter 13 tags email and phone; Chapter 14 masks them
FROM read_files('/Volumes/workspace/meridian/landing/customers',
                format => 'csv', header => true, inferColumnTypes => true);

CREATE OR REPLACE TABLE workspace.meridian.dim_equipment AS
SELECT equipment_id, customer_id, model
FROM read_files('/Volumes/workspace/meridian/landing/equipment',
                format => 'csv', header => true, inferColumnTypes => true);
