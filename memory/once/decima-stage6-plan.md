---
name: decima-stage6-plan
description: "Decima experiment rename work: Stage 6 (ID reads) plan doc location, key finding, owner decisions D1–D9 pending as of 2026-11-10"
metadata:
  node_type: memory
  type: project
  originSessionId: 0e859835-dcbf-42a9-a206-bed57dd3d9ef
  modified: 2026-11-10T19:32:09.234Z
---

User's goal (2026-11-09): let users rename experiments in the editor — the reason for the experiment_id migration. Post-Stage 5 followups plan was paused for this.

Plan: `nextjs_migration/docs/EXPERIMENT_ID_MIGRATION_STAGE_6_PLAN.md`; decisions D1–D9 accepted 2026-11-10. DEPLOYED to prod 2026-11-10 18:39–18:48 UTC (main ec8036b22, flag off); 7-day observation until 2026-11-17, then Stage 7 section 3. Prod frontend build gotcha: stale `.next/cache` broke `npm run build` and wiped `.next` (404 for ~4 min) — move cache aside before building. Implementation: 14 commits: rename relabels current-state tables (RENAME_PROJECTED_TABLES), alias-aware identity, editor rename UI behind EXPERIMENT_RENAME_ENABLED. Stage 7 runbook: EXPERIMENT_ID_MIGRATION_STAGE_7_RUNBOOK.md (not executed on prod; rehearsed locally night of 2026-11-11 in a sandbox with real API/UI and a recording BigQuery fake). Day plan: STAGE7_CANARY_CHECKLIST.md — 17 Nov journals + deploy night fixes (must be on prod BEFORE canary: name-only rename skips PATCH/other-field validation) + section 3; 18 Nov canary. Open owner decision F3: a superseded failed config-sync job blocks rename-back until the sync worker reruns, and a late retry resends its old payload to BQ. Backend 7595 passed.

Key finding: rename rewrites only canonical tables (ab_experiments, identities, name registry, events, outbox); all other state keeps the old name while runtime looks up by current name → after a rename precompute/raw refresh hit IntegrityError (unique experiment_id index), alerts silently stop, favorites 500, Confluence duplicates pages, prepared cron loop breaks. Stage 5 CP7 rehearsal never exercised post-rename pipelines.

**Why:** prevents re-deriving the inventory and over-trusting Stage 5 "rename is ready".
**How to apply:** status lives in STAGE6_WORKLOG.md; new shared_runtime modules break the Stage 5 source bundle (keep helpers in bundled modules); keep EXPERIMENT_RENAME_ENABLED off until the Stage 7 canary. Related: [[decima-critical-backup]].
