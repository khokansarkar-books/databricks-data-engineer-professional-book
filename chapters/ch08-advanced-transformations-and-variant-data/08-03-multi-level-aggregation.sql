-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: Joins and aggregations > Multi-level aggregation
-- Listing 3 of the chapter, as printed.

SELECT region, model, count(*) AS orders
FROM orders_enriched
GROUP BY ROLLUP (region, model);
