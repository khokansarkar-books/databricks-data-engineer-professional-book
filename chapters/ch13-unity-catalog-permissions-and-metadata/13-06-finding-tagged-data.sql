-- Chapter 13: Unity Catalog Permissions and Metadata
-- Section: Tags and comments > Finding tagged data
-- Listing 6 of the chapter, as printed.

SELECT table_name, column_name, tag_name, tag_value
FROM workspace.information_schema.column_tags
WHERE tag_name = 'pii';
