-- Chapter 14: ABAC, PII Protection, and Data Erasure
-- Section: Row filters and column masks > ABAC policies with governed tags
-- Listing 3 of the chapter, as printed.

CREATE OR REPLACE FUNCTION workspace.meridian.partial_email(email STRING)
RETURNS STRING
RETURN concat(left(email, 1), '***@', substring_index(email, '@', -1));
