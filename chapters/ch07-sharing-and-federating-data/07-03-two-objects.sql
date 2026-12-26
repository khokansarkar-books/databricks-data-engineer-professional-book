-- Chapter 7: Sharing and Federating Data
-- Section: Lakehouse Federation > Two objects
-- Listing 3 of the chapter, as printed.

-- 1. The connection, with credentials from a secret scope
CREATE CONNECTION parts_mysql TYPE mysql
OPTIONS (
  host 'parts-db.example.com',
  port '3306',
  user secret('meridian', 'parts_user'),
  password secret('meridian', 'parts_password'));

-- 2. The foreign catalog
CREATE FOREIGN CATALOG parts USING CONNECTION parts_mysql;

-- 3. Ordinary Unity Catalog grants
GRANT USE CATALOG ON CATALOG parts TO `planners`;
GRANT USE SCHEMA, SELECT ON SCHEMA parts.inventory TO `planners`;

-- 4. Query it like any table
SELECT sku, on_hand FROM parts.inventory.stock WHERE on_hand < 10;
