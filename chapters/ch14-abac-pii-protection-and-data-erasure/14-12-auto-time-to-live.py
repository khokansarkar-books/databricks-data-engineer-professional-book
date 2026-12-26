# Chapter 14: ABAC, PII Protection, and Data Erasure
# Section: Deleting data for good > Auto time-to-live
# Listing 12 of the chapter, as printed.

@dp.table(
    name="workspace.meridian.telemetry",
    auto_ttl={"timestamp_column": "event_time", "expire_in_days": 365},
)
def telemetry():
    ...
