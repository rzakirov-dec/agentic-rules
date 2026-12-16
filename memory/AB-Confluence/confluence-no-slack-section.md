---
name: confluence-no-slack-section
description: Never put the Slack summary on the Confluence PA page; it stays only in the local report / slack_summary.md
metadata:
  type: feedback
---

When publishing an experiment analysis to the Confluence PA page, do NOT include the «Короткое сообщение для Slack» section. It stays in the local `analysis_for_confluence.md` / `slack_summary.md` only.

**Why:** 667, 2026-12-10 — the published page contained the Slack block; the user removed it by hand: «только ты в конфлюенс не публикуй сообщение для слак (сейчас я сам убрал вручную)».

**How to apply:** when building the page body (e.g. `build_page_body.py` with `render_analysis_html`), cut the Slack heading and everything under it before publishing; check the rendered body has no «Slack» heading. Before any later republish, re-read the live page — the user may have edited it. Related: [[analysis-report-style]], [[confluence-access]].
