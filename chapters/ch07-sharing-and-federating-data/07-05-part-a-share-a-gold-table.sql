-- Chapter 7: Sharing and Federating Data
-- Section: Lab: share with the supplier, federate with planning > Part A: Share a gold table
-- Listing 5 of the chapter, as printed.

CREATE RECIPIENT IF NOT EXISTS parts_supplier_open
COMMENT 'Parts supplier, open sharing with a bearer token';

GRANT SELECT ON SHARE meridian_parts_share TO RECIPIENT parts_supplier_open;

DESCRIBE RECIPIENT parts_supplier_open;
