# Chapter 17: Capstone and Exam-Day Strategy
# Section: The capstone: Central goes live > Capstone lab: run the checklist
# Listing 1 of the chapter, as printed.

# Copy the Chapter 1 customers into a table, then add 50 Central customers (IDs 201-250)
spark.sql("""
  CREATE OR REPLACE TABLE workspace.meridian.customers_all AS
  SELECT * FROM read_files('/Volumes/workspace/meridian/landing/customers',
                           format => 'csv', header => true, inferColumnTypes => true)""")

rows = [(i, f"Customer {i}", f"customer{i}@example.com", f"555-{i:04d}", "Central")
        for i in range(201, 251)]
spark.createDataFrame(rows, "customer_id INT, name STRING, email STRING, phone STRING, region STRING") \
     .write.mode("append").saveAsTable("workspace.meridian.customers_all")

# Tag the new table so the Chapter 14 policy covers it
spark.sql("ALTER TABLE workspace.meridian.customers_all ALTER COLUMN email SET TAGS ('pii' = 'email')")
