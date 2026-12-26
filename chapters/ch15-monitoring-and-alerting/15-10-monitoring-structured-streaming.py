# Chapter 15: Monitoring and Alerting
# Section: Monitoring Structured Streaming
# Listing 10 of the chapter, as printed.

from pyspark.sql.streaming import StreamingQueryListener

class ProgressLogger(StreamingQueryListener):
    def onQueryStarted(self, event): pass
    def onQueryProgress(self, event):
        p = event.progress
        print(p.name, p.batchId, p.numInputRows, p.processedRowsPerSecond)
    def onQueryIdle(self, event): pass
    def onQueryTerminated(self, event): pass

spark.streams.addListener(ProgressLogger())
