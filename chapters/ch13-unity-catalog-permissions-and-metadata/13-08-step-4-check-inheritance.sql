-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: Lab: roles for Meridian > Step 4: Check inheritance
-- Listing 8 of the chapter, as printed.

CREATE TABLE workspace.meridian.new_gold_table AS SELECT 1 AS x;

SHOW GRANTS `meridian-analysts` ON TABLE workspace.meridian.new_gold_table;
SHOW GRANTS `meridian-contractors` ON TABLE workspace.meridian.new_gold_table;
