-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: VARIANT > Pull out what you query often
-- Listing 6 of the chapter, as printed.
-- FRAGMENT: part of a larger statement or file; it does not run on its own.

SELECT order_id,
       note:summary::string AS summary,
       note
FROM ...
