---
name: decima-test-only-prod-experiments
description: "Decima prod renames/tests only on test experiments or Once-project experiments; announce the exact list before acting; never Joi/Eva"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 0e859835-dcbf-42a9-a206-bed57dd3d9ef
  modified: 2026-11-22T10:25:16.918Z
---

Prod checks that mutate experiments in Decima (rename canary, second canary round, rename expansion list, smoke tests) run only on test experiments (`stage*-canary-*` or newly created test ones) or on Once-project experiments. Production experiments of Joi, Eva and other projects are never touched. Before renaming anything, name the exact experiments (name, experiment_id, project) to the owner in advance and wait for the go-ahead.

**Why:** owner, 2026-11-11, rejecting a Joi experiment as rename canary: «продовые у Джо и Евы точно не нужно трогать»; repeated 2026-11-18: «переименование делать только либо тестовых экспериментов, либо только экспериментов once проекта… заранее говори, какие эксперименты ты хочешь переименовывать».

**How to apply:** when choosing candidates, filter by project and prefer test experiments; list them with IDs before the step. Stage 7 canary: `stage2-canary-20260924T140905Z` → `stage7-rename-canary-20261118` (18 Nov). Owner shortened the Stage 7 gate on 18 Nov: dense second round 19 Nov evening + 48h observation, flag on permanently ~21 Nov; D8 = admins any, owners only experiments created after Stage 6 (session rename-perms-d8). 19 Nov: owner wants prod tests run only under their own account (no colleagues). They are the sole Decima admin, so never demote their role for a test — no UI path back to admin. Non-admin D8 path is checked read-only (`scripts/stage7_d8_readonly_check.py`) plus tests. Stage 7 closed 22 Nov 2026 ~10:25 UTC (owner moved the 21 Nov evening to Sunday morning with 0 active users): D8 live, permanent rename flag `zz-experiment-rename.conf`, r2-c renamed to `stage7-rename-r2-d-20261121`; restore floor `20261122T102216Z`. Related: [[decima-stage6-plan]], [[decima-prod-change-timing]].
