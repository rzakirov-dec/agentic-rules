---
name: decima-streamlit-retired
description: "Decima legacy Streamlit UI is not deployed and the owner will remove it; don't spend effort fixing or testing it"
metadata:
  node_type: memory
  type: project
  originSessionId: efe4f53d-0403-4265-b9d0-3a98ef43cf18
  modified: 2026-11-17T10:15:23.656Z
---

Decima's legacy Streamlit UI (`ab_test_utils/ui_modules`, `experiment_management/experiment_forms.py`, `abviz_*`, `manage_streamlit.sh`) is not deployed in production, and the owner plans to remove it entirely (said 2026-11-17).

**Why:** the owner considers it dead code; only the Next.js frontend and the FastAPI backend matter.

**How to apply:** when a change has to touch every writer or reader (e.g. metric version pins), list Streamlit paths as "not covered, Streamlit is being removed" instead of fixing or testing them. Don't raise Streamlit gaps as open questions.
