-- Chapter 16: Debugging, Bundles, and CI/CD
-- Section: Lab: break, repair and redeploy the nightly job > Part B: diagnose
-- Listing 8 of the chapter, as printed.

SELECT * FROM workspace.meridian.tech_note_parts WHERE try_cast(qty AS INT) IS NULL;
