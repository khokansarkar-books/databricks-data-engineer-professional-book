# Chapter 4: Stateful Streaming and Exactly-Once Recovery
# Section: Event time, watermarks and late data
# Listing 1 of the chapter, as printed.

readings.withWatermark("event_time", "3 hours")
