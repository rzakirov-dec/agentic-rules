---
name: feedback-commit-only-own-paths
description: "In the shared Once_researches checkout commit with `git commit -- <own paths>`; `git add` + plain commit also takes other sessions' staged changes"
metadata:
  node_type: memory
  type: feedback
  originSessionId: ec390ddc-7a21-46fe-bb9e-ced1134b52a8
  modified: 2026-12-01T12:43:56.535Z
---

Commit in shared checkouts (Once_researches, Once_Analytics_Knowledge) only with explicit paths: `git commit -m ... -- <my paths>`, and check `git show --stat HEAD` afterwards.

**Why:** 01.12.2026 my commit b45d5d95 (nov growth attribution) picked up a rename another session had already staged (`adhoc/revenue_retention_2026_12/data/...csv`), because `git add <mine>` + plain `git commit` commits the whole index. The dispatcher flagged it; not reverted.

**How to apply:** never rely on `git add` alone; for a file that also has others' uncommitted hunks, stage only my hunk (hash-object + update-index) and commit with `--` paths. Related: [[dispatcher-shared-board]].
