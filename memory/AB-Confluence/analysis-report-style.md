---
name: analysis-report-style
description: Style requirements for analysis_for_confluence.md and Slack summaries of Once experiments
metadata:
  node_type: memory
  type: feedback
  originSessionId: 8b917865-75ac-4305-a4e9-2b058e308d6a
  modified: 2026-11-30T20:59:53.797Z
---

Report (closest reference: experiments/649, with more restrained bold):
- Russian, minimal anglicisms; plain Russian decision wording (no `product_compromise` etc. in visible text).
- Metric first mention: Russian name + code, e.g. «конверсия в первую покупку (CR2)», «выручка на зарегистрированного пользователя (ARPU)», «возврат через 14 дней (RR14)»; then code only.
- **Bold** only the decision and a few key numbers in body text; tables — plain numbers. Backticks only for technical keys/tags/field names, never for every number.
- Comma as decimal separator. Key metrics: control → test, change, p-value, CI if it affects the decision. Don't cram all stats into every paragraph.
- Start with short decision + 3–5 key arguments with numbers; don't dump all metrics; no source/query tech details (keep SQL/CSV/notebooks as separate artifacts in the experiment folder).
- Separate sections for decision, risks, monitoring metrics, next step.

Slack (621/623 dense paragraphs are NOT the reference): short blocks/bullets, ~8–15 visual lines:
1) experiment title 2) decision 3) 2–4 key results with numbers 4) main risk/limitation 5) next actions. Tech details only if needed to avoid misreading (e.g. traffic split changed mid-test).

Less filler, more facts (user 2026-11-30 on 654: «поменьше воды … побольше фактов … формулировки однозначно интерпретируемы и просты для менеджеров, язык не только технический»):
- every claim has a number and says whom/which window it refers to; no «похоже», «по сути», «формально»; no repeating one thought across sections;
- one wording — one reading (e.g. «доля со второй покупкой без приза: 46,0% в контроле, 45,7% в тесте, разница незначима», not «вторых покупок не стало больше»);
- no unexplained jargon in conclusions (ДИ, MDE, Holm, «нижняя/точечная оценка», guardrails); explain «незначимо» once in plain words; method caveats go to «Контекст» or a line under a table.

Scannable format (user 2026-12-14 on 681: «прочитать быстро и чтобы было максимально понятно сразу… сейчас выглядит как история»; keep all blocks, change presentation). Reference: experiments/681/analysis_for_confluence.md:
- section headings state the conclusion («Деньги: рост выручки не обнаружен»), then one bold line-conclusion, then a table, then ≤ 2–4 bullets of ≤ 30 words that do not repeat table numbers;
- significance as ▼/▲ markers with one legend under the first table (no «надёжно / не доказано» in every cell); level and change in separate columns;
- all reading caveats in one short block «Что учитывать при чтении» right after the verdict; method details in the last section «Условия теста и методика» (table);
- no repeat sections («Что улучшилось», «Что ухудшилось», «Финальный вывод»); prose-as-data (per-country, per-control, top payers) becomes tables;
- causal claims keep their status («согласуется», «оценка», «причина не установлена»).

**Why:** user feedback 2026-09-25 and 2026-11-30.
**How to apply:** every report. See [[analysis-rules-priority]], [[multiple-testing-policy]].
