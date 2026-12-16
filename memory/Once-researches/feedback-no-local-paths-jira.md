---
name: feedback-no-local-paths-jira
description: "Never put local file paths or repo folders (adhoc/..., README, .md) into Jira, Confluence or other shared texts"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8df197b2-5ac0-4dd1-9d1d-50d14e08c16c
  modified: 2026-11-12T19:06:08.832Z
---

Do not write local paths (`Once_researches/adhoc/...`, `OPEN_QUESTIONS.md`, `README`, `/Users/...`) into Jira comments, task descriptions, Confluence or messages for colleagues.

**Why:** the user (12.11.2026, PA-439) pointed out these are local data nobody else can open; they only add noise to shared texts.

**How to apply:** in shared texts name only things others can reach — Jira keys, dashboard/Superset links, MSSQL object names (procedure, tables, SQL Agent job). Keep local paths for the user's own reports and the knowledge base. Related: [[feedback-exec-dashboards]] (same rule for dashboards), [[feedback-russian-status]].
