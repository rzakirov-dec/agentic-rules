---
name: analysis-timing
description: "Don't run A/B result analysis before the agreed summary date; when design is asked, stop at design"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8d1f3c18-3ed4-4537-b800-d34ecbf0c2e9
  modified: 2026-12-03T14:20:14.842Z
---

When the task is intake + design of a running experiment, deliver the design and stop. Do not compute results (even a "preliminary preview") before the date the user set for summarizing — e.g. 654: design expected 25.11, results only on Friday after the test end.

**Why:** user feedback 2026-11-25 on 654 — a premature full analysis was not wanted; looking at results before the design is approved also weakens the design (it becomes post-hoc).
Design itself is agreed step by step BEFORE drafting the YAML or computing parameters: first problem + hypothesis + changes, then the metric map (target / guardrail / control / auxiliary), then windows, audience, margins, decision table. Propose each block in chat and wait for the user's OK. Also: an analysis/re-evaluation request without an agreed design (e.g. 600 Web, 2026-12-03) — start by agreeing the design, not by computing results.

**Why (2026-12-03, 600 Web):** «нам для начала нужно согласовать все до результатов: проблема, гипотеза, карта метрик и тп. А ты сразу все уже сделал до согласования».

**How to apply:** for a running test do preflight that doesn't touch outcome metrics (SRM, tags, overlaps, exposure only if asked), write the design, ask for approval, then wait for the summary date. Related: [[analysis-workflow-permissions]], [[design-yaml-rules]].
