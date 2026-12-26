-- Chapter 16: Debugging, Bundles, and CI/CD
-- Section: Reading a failure > Classify the error
-- Listing 1 of the chapter, as printed.

SELECT sum(cast(qty AS INT)) FROM parts;
-- [CAST_INVALID_INPUT] The value 'N/A' of the type "STRING" cannot be cast to "INT" ...

SELECT sum(try_cast(qty AS INT)) AS total,
       count_if(try_cast(qty AS INT) IS NULL) AS bad_rows
FROM parts;
-- On the 3-row test sample (12, 7, 'N/A'): total 19, bad_rows 1
