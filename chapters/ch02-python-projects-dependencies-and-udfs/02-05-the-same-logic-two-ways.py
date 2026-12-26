# Chapter 2: Python Projects, Dependencies, and UDFs
# Section: Choose the right function > The same logic two ways
# Listing 5 of the chapter, as printed.

from pyspark.sql import functions as F
from pyspark.sql.functions import pandas_udf
import pandas as pd

# Built-in: the right answer
df.withColumn("temp_f", F.col("temperature_c") * 9 / 5 + 32)

# Pandas UDF: same result, more overhead
@pandas_udf("double")
def to_fahrenheit(c: pd.Series) -> pd.Series:
    return c * 9 / 5 + 32

df.withColumn("temp_f", to_fahrenheit("temperature_c"))
