-- Chapter 16: Debugging, Bundles, and CI/CD
-- Section: Lab: break, repair and redeploy the nightly job > Part A: cause a failure
-- Listing 6 of the chapter, as printed.

CREATE OR REPLACE TABLE workspace.meridian.tech_note_parts AS
SELECT n.order_id,
       variant_get(p.value, '$.sku', 'string') AS part,
       variant_get(p.value, '$.qty', 'string') AS qty
FROM workspace.meridian.tech_notes n,
     LATERAL variant_explode(n.note:parts) p;

INSERT INTO workspace.meridian.tech_note_parts (order_id, part, qty) VALUES (999999, 'belt', 'N/A');
