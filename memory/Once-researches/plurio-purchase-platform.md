---
name: plurio-purchase-platform
description: "Plurio «Reg Source как в Weekly» — DE-пакет 4 таблиц с purchaseplatform + переименование source, готов 24.11.2026"
metadata:
  node_type: memory
  type: project
  originSessionId: 4f69a3be-d47a-42fa-877d-b196cd118494
  modified: 2026-11-24T20:36:16.913Z
---

Пакет для DE (Лёша): `adhoc/plurio_integration/purchase_platform/` — SPEC.md, sql/ (полные ALTER Calendar/Cohort_Fill
собираются `sql/build_reference.py` из `outputs/live_defs`; перед выкатом пересобрать, если процедуры менялись),
ACCEPTANCE.md + validation/ (харнесс = SELECT-эквивалент эталона, acceptance.py harness|tables), RESULTS.md.
Прогон 24.11: харнесс = продакшн по всем ключам; Weekly RC W40–W47 — расхождения только scam/fraud-после-атрибуции.

**Why:** пользователь хочет минимум итераций с DE и Plurio; аналитика не создаёт объекты в MSSQL (даже #temp) —
поэтому процедуры проверены PARSEONLY + харнессом, исполнение — у DE (A13 после выката).

**How to apply:** факты и контракт — в базе знаний (data/plurio_marts.md, cases/plurio_purchase_platform_20261124.md);
передача — через сессию lyosha-planning. См. [[once-knowledge-base]].
