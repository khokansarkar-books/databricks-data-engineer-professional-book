-- Chapter 10: Data Modeling for the Lakehouse
-- Section: Metric views > Querying one
-- Listing 4 of the chapter, as printed.

SELECT `Region`,
       MEASURE(`Orders`) AS orders,
       MEASURE(`First-Time Fix Rate`) AS ftf_rate
FROM workspace.meridian.service_metrics
GROUP BY `Region`
ORDER BY `Region`;
