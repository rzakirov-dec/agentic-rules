---
name: decima-prod-change-timing
description: "Decima prod changes that affect users (restarts, maintenance windows, schema work) only from ~18:00 UTC; daytime = read-only/local"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 0e859835-dcbf-42a9-a206-bed57dd3d9ef
  modified: 2026-11-11T09:33:31.371Z
---

User-affecting Decima prod work (service restarts, stopping writers, schema rebuilds, VACUUM, flag flips) starts no earlier than ~18:00 UTC. Before evening, users' work with the service must not be noticeably affected — daytime is for local work, read-only prod checks and copies.

**Why:** owner, 2026-11-11: «мы не должны до вечера аффектить сильно пользователям работу с сервисом»; Stage 8 windows agreed «с 18 UTC».

**How to apply:** schedule prod steps (Stage 7 checklist, Stage 8 waves 8B/8C on separate evenings) from 18:00 UTC; heavy read queries on the 26 GB DBs (full COUNT, dbstat) also wait for evening or run on a snapshot. Related: [[decima-stage6-plan]], [[decima-stage6-worklog]].
