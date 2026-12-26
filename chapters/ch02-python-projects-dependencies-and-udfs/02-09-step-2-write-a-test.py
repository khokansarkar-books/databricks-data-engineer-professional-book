# Chapter 2: Python Projects, Dependencies, and UDFs
# Section: Lab: package the Meridian scoring code > Step 2: Write a test
# Listing 9 of the chapter, as printed.

import sys, pytest
sys.dont_write_bytecode = True
sys.path.insert(0, "src")   # the package lives under src/
pytest.main(["-q", "tests", "-p", "no:cacheprovider"])
