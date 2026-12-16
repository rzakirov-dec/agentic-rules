---
name: product-context-location
description: Where Once/Winksy product context and the freshest BQ table specs live (outside the DECIMA repo)
metadata:
  node_type: memory
  type: reference
  originSessionId: c071baa8-b563-49b8-97c2-b3371c54d26c
  modified: 2026-10-27T11:08:40.184Z
---

When the user says "product context" / "docs со схемами таблиц", they mean:
- `~/PycharmProjects/Once_researches/product_context/` — product overview, economics (MCF), metrics glossary, metric tree, data sources, open questions, decision log. Read order is in its `AGENTS.md`.
- `~/PycharmProjects/Once_researches/docs/bq_table_specs/` — JSON specs of BQ OLAP tables (`tables_index.json` is the entry point).

`AB_Lab/DECIMA_AB_Dashboard/docs/bq_table_specs/` is an older copy: it lacks `olap_events_command_cutted_add_np` and still documents the legacy `olap_registrations_aggregates_np` instead of the active `registrations_aggregates_np` (checked 2026-10-27).
