-- Chapter 7: Sharing and Federating Data
-- Section: Lab: share with the supplier, federate with planning > Part A: Share a gold table
-- Listing 7 of the chapter, as printed.

REVOKE SELECT ON SHARE meridian_parts_share FROM RECIPIENT parts_supplier_open;
