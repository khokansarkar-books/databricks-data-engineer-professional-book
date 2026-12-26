# Chapter 4: Stateful Streaming and Exactly-Once Recovery
# Section: Lab: deduplicate, count and recover > Step 1: Deliver the first half
# Listing 5 of the chapter, as printed.

BASE = "/Volumes/workspace/meridian/landing"
STREAM_IN = f"{BASE}/telemetry_stream"
CP = f"{BASE}/_checkpoints"

for n in (0, 1):
    dbutils.fs.cp(f"{BASE}/telemetry/part_{n}.json", f"{STREAM_IN}/part_{n}.json")
