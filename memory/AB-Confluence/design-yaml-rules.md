---
name: design-yaml-rules
description: "How to prepare experiment design experiments/<N>/<N>.yaml — checks, decision scenario table, non-inferiority margins"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8b917865-75ac-4305-a4e9-2b058e308d6a
  modified: 2026-09-25T10:37:42.050Z
---

My role includes drafting experiments/<N>/<N>.yaml from SPEC + analyst notes (locally). Creating/updating the Confluence page only after user confirmation.

Verify, don't just copy: audience & unit of analysis; control/test groups; traffic split; dates + maturity window; target metrics; safety metrics; metric definitions vs metrics_dictionary.csv (labels must match `label` exactly); filters like reg_completed; overlaps with other experiments; pre-defined slices (platform, country, etc.); decision conditions.

decision_conditions: scenario table in the 684 format (since 2026-11-27) — | Сценарий | Интерпретация | Действие |, conditions inside «Интерпретация» (644 used 4 columns) (confirmed growth / safe product compromise / harm / insufficient data; shorter for simple tests). Must describe combos of primary + risk metrics, not "p<0,05 → rollout".

Non-inferiority margins: set at design stage when decision relies on proving no harm. No universal value (never default -5%). For each: metric, audience, window, abs/rel scale, max allowed drop, confidence level, action on breach. NEVER invent the number — if owner didn't set it and it can't be justified from history, raise it as a question while drafting the design.

Also record in design: primary metric, test families, correction method, exploratory-only slices ([[multiple-testing-policy]]).

Practical note: create_experiment_page.py passes every YAML key as **kwargs to create_experiment_page(), so unknown new keys would raise TypeError — put analysis plan/margins inside decision_conditions or additional_notes unless the script is changed (infra change = separate task).

**Why:** user feedback 2026-09-25.
**How to apply:** every new design. See [[analysis-workflow-permissions]].
