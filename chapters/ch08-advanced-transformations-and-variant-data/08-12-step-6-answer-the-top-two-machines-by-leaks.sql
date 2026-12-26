-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: Lab: technician notes and repeat failures > Step 6: Answer “the top two machines by leaks”
-- Listing 12 of the chapter, as printed.

WITH leaks AS (
  SELECT w.equipment_id, count(*) AS leak_count
  FROM workspace.meridian.tech_notes n
  JOIN workspace.meridian.work_orders_current w USING (order_id)
  WHERE variant_get(n.note, '$.summary', 'string') = 'Found leak'
  GROUP BY w.equipment_id),
ranked AS (
  SELECT *,
         row_number() OVER (ORDER BY leak_count DESC, equipment_id) AS rn,
         rank()       OVER (ORDER BY leak_count DESC) AS rk,
         dense_rank() OVER (ORDER BY leak_count DESC) AS drk
  FROM leaks)
SELECT count_if(rn <= 2) AS row_number_top2,
       count_if(rk <= 2) AS rank_top2,
       count_if(drk <= 2) AS dense_rank_top2
FROM ranked;
