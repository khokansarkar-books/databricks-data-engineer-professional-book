-- Chapter 2: Python Projects, Dependencies, and UDFs
-- Section: Lab: package the Meridian scoring code > Step 4: Publish the masking function
-- Listing 11 of the chapter, as printed.

CREATE OR REPLACE FUNCTION workspace.meridian.mask_email(email STRING)
RETURNS STRING
COMMENT 'Keeps the first letter and domain of an email address'
RETURN concat(left(email, 1), '***@', substring_index(email, '@', -1));

SELECT workspace.meridian.mask_email('customer17@example.com');   -- c***@example.com
