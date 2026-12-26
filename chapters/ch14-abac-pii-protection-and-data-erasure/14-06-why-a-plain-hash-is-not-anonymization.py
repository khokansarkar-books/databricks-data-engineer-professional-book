# Chapter 14: ABAC, PII Protection, and Data Erasure
# Section: Anonymization and pseudonymization > Why a plain hash is not anonymization
# Listing 6 of the chapter, as printed.

salt = dbutils.secrets.get(scope="meridian", key="pii-salt")

from pyspark.sql import functions as F
pseudo = (spark.table("workspace.meridian.customers_silver")
  .withColumn("customer_token",
              F.sha2(F.concat(F.lit(salt), F.lower("email")), 256))
  .drop("name", "email", "phone"))
