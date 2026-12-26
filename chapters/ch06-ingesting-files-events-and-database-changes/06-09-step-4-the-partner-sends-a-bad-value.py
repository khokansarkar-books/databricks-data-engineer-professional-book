# Chapter 6: Ingesting Files, Events, and Database Changes
# Section: Lab: a partner feed that changes shape > Step 4: The partner sends a bad value
# Listing 9 of the chapter, as printed.

dbutils.fs.put(f"{DROP}/day_03.csv",
  "customer_id,name,email,phone,region,segment\n"
  "C-203,Customer 203,customer203@example.com,555-0103,West,SMB\n", True)

ingest()
