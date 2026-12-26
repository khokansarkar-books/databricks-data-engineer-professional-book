# Chapter 6: Ingesting Files, Events, and Database Changes
# Section: Lab: a partner feed that changes shape > Step 3: The partner adds a column
# Listing 8 of the chapter, as printed.

dbutils.fs.put(f"{DROP}/day_02.csv",
  "customer_id,name,email,phone,region,segment\n"
  "201,Customer 201,customer201@example.com,555-0101,North,Enterprise\n"
  "202,Customer 202,customer202@example.com,555-0102,East,SMB\n", True)

ingest()
