-- Chapter 8: Advanced Transformations and VARIANT Data
-- Section: Window functions
-- Listing 1 of the chapter, as printed.
-- FRAGMENT: part of a larger statement or file; it does not run on its own.

function() OVER (
  PARTITION BY equipment_id        -- which rows belong together
  ORDER BY changed_at              -- their order within the group
  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW   -- the frame
)
