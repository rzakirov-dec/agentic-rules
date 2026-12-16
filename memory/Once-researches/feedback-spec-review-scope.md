---
name: feedback-spec-review-scope
description: "Spec approval review for Once — what is the analyst's business, and check data/catalogs/own past specs before claiming gaps or asking the BA"
metadata:
  node_type: memory
  type: feedback
  originSessionId: c7ccd011-092b-46bd-84c3-30d51b2a8e41
  modified: 2026-11-23T21:46:37.527Z
---

When reviewing a Once spec (ТЗ) for analytics approval:
- Don't comment on split/group shares — that's product's call ("вопрос не к нам").
- «Пересечения с экспериментами» in the spec = technical dependency of the feature on other features, not A/B audience overlap. Don't flag running experiments there.
- Before writing "event X is missing / not distinguishable", check the live Confluence catalogs (Analytic back/front events, REVIEW), the analytics section of the related earlier specs (the user wrote many himself, e.g. 549 stories), and annals data.
- Event requirements: first look for an existing event of the same action and extend it (new `location` values, new params) instead of a new event; reuse existing parameter names (naming inconsistency is the team's biggest event problem). Write them as tables like specs 669/675/690: «Изменить» and «Создать», columns Событие / Триггер / Параметры (a., b., c.). For head spec + child specs, analytics goes into each child spec (BA decision 17.11.2026), shared rows marked «общее с N.N»; screen column only when needed.
- But extend only an event of the *same action*: `user_chat_click` = click on a chat button (transition), not "message sent" — don't stuff sends into it (694, 23.11.2026). Reuse existing `location` values; a new value only for a new screen. Place params follow the approved naming rule in KB `events/README.md` (23.11.2026): location = screen of the event, previousLocation = screen came from, source = UI element that launched the action (snake_case, e.g. `profile_input` in 694), reason = what triggered a paywall — never encode place into `reason` (dashboards filter exact values).
- When a new event is unavoidable, give it a concrete name and params copied from the closest analog event (694: `profile_message_sent` modeled on `story_message_sent` — holderId, from, isPaid/isFree), not "name set by developers". Before proposing backend/billing changes for tracking, check if the front event already answers it (user prefers the simplest option).
- Mechanics questions (e.g. "does the animator's like create a Like Match?") — answer from data first; ask the BA only what data can't settle.

**Why:** 17.11.2026, 688.2 review: user rejected the intersections and split remarks, and challenged "not distinguishable" claims made without checking the 549 event order and catalogs.
**How to apply:** keep spec reviews to the analytics section (events, metrics, data visibility); verify every claim against catalogs/specs/data before it goes into a thread. Related: [[feedback-research-before-tests]], [[once-knowledge-base]].
