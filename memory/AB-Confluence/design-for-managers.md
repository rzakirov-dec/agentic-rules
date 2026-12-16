---
name: design-for-managers
description: "Experiment design (<N>.yaml / PA page) is for managers — no process notes, DECIMA/SQL/tags/event names or QA findings"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8d1f3c18-3ed4-4537-b800-d34ecbf0c2e9
  modified: 2026-11-25T13:20:51.611Z
---

The design page is read by managers. Keep it to problem, hypothesis, changes, metrics in plain words, configuration, parameters (alpha/beta, margins, MDE), decision table and only notes that change the decision.

Do NOT put there: "written retroactively / results were visible", DECIMA config issues (Duplicate links/tags, role mismatches, SQL filters), tag names in text (the tag only as the header row, as in 684), table/event names (`annals_event_np`, `Granted`, `rouletteState`), SRM per source, data QA findings, "user decided on <date>". Those go to the `technical_notes` block of <N>.yaml (not rendered) and the README journal. Reference format: experiments/684 (`design_details` tables: targets with denominator+window, auxiliary blocks, controls, configuration, parameters table База/Разброс/MDE/Допустимая потеря; 3-column decision table; no empty «Результаты»; renderer writes HTML + .md and asserts no tech terms). Order of metric blocks: Целевые → Вспомогательные → Контрольные.

**Why:** user feedback 2026-11-25 on 654: «Технические детали мы можем сами решить, зачем это нести в дизайн, который будут читать менеджеры?»
**How to apply:** every design YAML and render script text. Related: [[design-yaml-rules]], [[analysis-report-style]].
