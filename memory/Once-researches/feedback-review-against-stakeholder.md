---
name: feedback-review-against-stakeholder
description: "Closing a stakeholder's review comments — verify against their verbatim words and reproduce the exact report view they quote"
metadata:
  node_type: memory
  type: feedback
  originSessionId: b2d77f37-014d-48a0-8535-1a14373c1c61
  modified: 2026-11-24T13:23:34.797Z
---

When closing review comments (e.g. Lena on PA-504), check "is it closed?" against the commenter's verbatim text, not against my own list of edits, and reproduce the exact number they quote in the exact report view/filters they use before explaining a mismatch.

**Why:** 24.11.2026 the user caught me claiming PA-504 comments were closed: reviews had checked my diff, so a half-closed comment (weekly units) passed; and I explained her "ROAS week 39 paid back" with co-registrations/cumulative ROAS, while she meant the week-39 cohort in Weekly with Source = Web (by payment platform: 1,08 vs 0,80 by registration). User: «ты вообще не смотрел логику расчета метрик викли репорта?»

**How to apply:** give the reviewer (Fable/acceptance) the verbatim comments as the criterion; ask the user which slice/filters the stakeholder looked at if unsure; for Weekly ROAS reproduce via dashboard 1403 chart API. Don't announce "готово" before that check. See [[once-knowledge-base]].
