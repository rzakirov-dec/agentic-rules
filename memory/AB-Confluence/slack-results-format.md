---
name: slack-results-format
description: How the user posts experiment results in #once_dev — top post with SPEC link «– итоги», summary as a quoted thread reply
metadata:
  type: feedback
---
User's own format for experiment results in Slack #once_dev (seen in posts for 667, 654, 576, 626, 645, 600; asked 2026-12-14 to match it instead of an emoji layout):

- Top-level post: `<SPEC link|NNN. Эксп. …> – итоги` (or «– повторная оценка»).
- Summary goes as a thread reply, whole text in a quote block (`>`).
- First line italic: `_NNN. Название — итог: <решение>_`.
- One line «Тест: …» / «Что меняли: …» with platform, period, size.
- Italic section labels: `_Результаты_`, `_Риск_` (if any), `_Рекомендация_`; bullets `•`, metric «A → B (±x%, надёжно / не доказано)», no trailing periods in bullets.
- Last line: «Подробнее можно почитать в <PA link|доке> эксперимента».
- Metric results: NOT a ``` code-block table (does not render in Slack, user 2026-12-14). Use one short line per metric with lifts only: header «_Результаты_ (к контролю: Тест 1 / Тест 2)», lines «• Метрика: ▼ −4,5% / ▼ −3,6%», one legend line. Bullets with prose only for why/риск/рекомендация.
- Text the user pastes by hand must be paste-safe: no <url|text> links (bare URLs), no «>» quote, no *asterisks* (a footnote «*» can pair with another and bold text — use ¹), no nested indents (use «–» lines). User 2026-12-14: «чтобы при вставке все ожидаемо считалось».
- No emojis; then a separate reply tagging the product owners (e.g. «давайте откатывать» / «fyi»).

**Why:** this is the established team format; an emoji-heavy variant looked foreign.
**How to apply:** draft every results Slack text this way, still 8–15 lines and within [[analysis-report-style]] rules; never claim more than the report.
