# Chapter 6: Ingesting Files, Events, and Database Changes
# Section: Lab: a partner feed that changes shape > Part A, Step 1: Start the partner drop
# Listing 6 of the chapter, as printed.

BASE = "/Volumes/workspace/meridian/landing"
DROP = f"{BASE}/partner_drop"
dbutils.fs.mkdirs(DROP)
dbutils.fs.cp(f"{BASE}/customers/customers.csv", f"{DROP}/day_01.csv")
