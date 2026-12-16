---
name: once-knowledge-base
description: "Single Once analytics KB at ~/PycharmProjects/Once_Analytics_Knowledge — read before data/metric/experiment work, write new durable facts there"
metadata:
  node_type: memory
  type: project
  originSessionId: 32c7774e-a239-4a0a-9840-33b2512a5cf6
  modified: 2026-11-11T10:04:09.930Z
---

Decided 2026-11-11: the single knowledge base for all Once work is the git repo `~/PycharmProjects/Once_Analytics_Knowledge` (opened by the user in Obsidian). Simplified that day: per-file front matter (title/type/status/verified/sources) instead of catalog.json/sources.json; entry `index.md`, rules `AGENTS.md`, `scripts/validate.py`. Sections: product, access, data (+tables), events, metrics, experiments, specs (index of all 1730 Confluence SPEC pages), projects, workflows, methods, reporting, cases, decisions. Wired to all sessions via `~/.claude/CLAUDE.md`.

**Why:** knowledge was scattered over product_context, bq_table_specs, adhoc READMEs, AB_Confluence, DECIMA, Confluence PA/SPEC and agent memories; the user wants many parallel sessions (and later a dispatcher session) to share one source.

**How to apply:** team knowledge (tables, metrics, lineage, project status) goes into the KB, not into this memory; memory keeps only personal preferences and pointers. Confluence export method: in-app browser session + REST (`/wiki/api/v2/spaces/<id>/pages`, `/wiki/rest/api/content/<id>?expand=body.storage`); Confluence databases (e.g. PA «Once Experiments» 237121773) have no REST rows — read the same-origin iframe grid `td[data-testid=database-cell]` while scrolling. See [[superset-browser-automation]], [[event-catalog-gaps]].
