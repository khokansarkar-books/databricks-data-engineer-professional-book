# Chapter 4: Stateful Streaming and Exactly-Once Recovery
# Section: Lab: deduplicate, count and recover > Step 3: Run, deliver the rest, run again
# Listing 7 of the chapter, as printed.

run_stream()

for n in (2, 3):
    dbutils.fs.cp(f"{BASE}/telemetry/part_{n}.json", f"{STREAM_IN}/part_{n}.json")

run_stream()
