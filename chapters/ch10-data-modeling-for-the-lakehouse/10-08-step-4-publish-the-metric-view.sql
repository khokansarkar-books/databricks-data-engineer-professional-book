-- Chapter 10: Data Modeling for the Lakehouse
-- Section: Lab: a star schema and one first-time fix rate > Step 4: Publish the metric view
-- Listing 8 of the chapter, as printed.

SELECT `Region`,
       MEASURE(`Orders`) AS orders,
       round(100 * MEASURE(`First-Time Fix Rate`), 1) AS ftf_rate
FROM workspace.meridian.service_metrics
GROUP BY `Region`
ORDER BY `Region`;
