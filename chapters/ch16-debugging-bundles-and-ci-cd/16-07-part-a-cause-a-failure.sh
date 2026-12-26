# Chapter 16: Debugging, Bundles, and CI/CD
# Section: Lab: break, repair and redeploy the nightly job > Part A: cause a failure
# Listing 7 of the chapter, as printed.

databricks bundle deploy -t dev
databricks bundle run -t dev meridian_nightly
