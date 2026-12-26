# Chapter 4: Stateful Streaming and Exactly-Once Recovery
# Section: Output modes and stateful operations > Common stateful operations
# Listing 3 of the chapter, as printed.

# Repeats share an ID and arrive within the watermark of each other
clean = (readings
         .withWatermark("event_time", "3 hours")
         .dropDuplicatesWithinWatermark(["event_id"]))
