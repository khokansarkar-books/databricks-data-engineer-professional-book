-- Chapter 6: Ingesting Files, Events, and Database Changes
-- Section: Lab: a partner feed that changes shape > Step 4: The partner sends a bad value
-- Listing 10 of the chapter, as printed.

SELECT customer_id, name, segment, _rescued_data
FROM workspace.meridian.partner_customers
WHERE customer_id IS NULL OR customer_id > 200;
