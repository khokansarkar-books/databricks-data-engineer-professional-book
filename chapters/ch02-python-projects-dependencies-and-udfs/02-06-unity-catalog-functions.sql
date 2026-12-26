-- Chapter 2: Python Projects, Dependencies, and UDFs
-- Section: Choose the right function > Unity Catalog functions
-- Listing 6 of the chapter, as printed.

-- SQL: mask an email address
CREATE OR REPLACE FUNCTION workspace.meridian.mask_email(email STRING)
RETURNS STRING
RETURN concat(left(email, 1), '***@', substring_index(email, '@', -1));

-- Python: logic SQL can't express easily
CREATE OR REPLACE FUNCTION workspace.meridian.f_to_c(f DOUBLE)
RETURNS DOUBLE
LANGUAGE PYTHON
AS $$
return (f - 32) * 5 / 9
$$;
