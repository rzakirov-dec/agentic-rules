---
name: confluence-access
description: How to read SPEC/PA Confluence pages when the API token fails — built-in browser session + in-page REST fetch
metadata:
  node_type: memory
  type: reference
  originSessionId: 8b917865-75ac-4305-a4e9-2b058e308d6a
  modified: 2026-09-25T10:47:15.210Z
---

- Hardcoded Confluence API token in creating_doc/create_experiment_page.py returns 403 "Current user not permitted to use Confluence" (checked 2026-09-25; likely expired). No other token on the machine. Publishing scripts will fail until a new token is issued.
- Working read path: built-in browser pane, user logs in themselves at getonce.atlassian.net; then `fetch('/wiki/rest/api/content/search?cql=...')` and `/wiki/rest/api/content/<id>?expand=body.view,body.storage,version` via javascript_tool (same-origin cookies). Attachments: `/child/attachment`.
- SPEC space = source spec (title "<N>. Эксп. ..."); PA space = design/results page. Search by `space = SPEC AND title ~ "<N>"`. Same-title pages in personal spaces are usually QA test plans — ignore.

**How to apply:** when a spec is needed and spec_link/API fails. See [[analysis-workflow-permissions]].
