---
name: decima-stage6-worklog
description: "During Decima Stage 6/7 work, read nextjs_migration/docs/STAGE6_WORKLOG.md first after any context compaction; update it after every checkpoint"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 0e859835-dcbf-42a9-a206-bed57dd3d9ef
  modified: 2026-11-09T23:43:09.034Z
---

Before continuing Stage 6/7 work after a context reset, read `nextjs_migration/docs/STAGE6_WORKLOG.md` in the stage5 integration worktree (`~/.codex/worktrees/stage5-integration-20261026/once/AB_Lab/DECIMA_AB_Dashboard`) and `git log --oneline -15`. During the night of 2026-11-11 read `nextjs_migration/docs/STAGE7_NIGHT_PLAN_2026-11-11.md` FIRST (night plan N1–N6 + progress log with "next action"); update it after every step. Update its status/checkpoint table and journal after every checkpoint, with a "сверка с планом" note.

**Why:** the user explicitly asked (2026-11-10) for status logging with checkpoints and plan validation so compaction doesn't cause duplicated work or misunderstanding.
**How to apply:** night work is local only (no push/restart/prod writes without the user's yes); Stage 7 = prepare locally, execute only with approval. Related: [[decima-stage6-plan]], [[stage5-step-log]].
