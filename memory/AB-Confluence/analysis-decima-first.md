---
name: analysis-decima-first
description: "Experiment results come from DECIMA's calculation; local BQ calculations only for what DECIMA lacks; no observation-losing window swaps"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 0308db0c-0b4a-4f1e-a329-c72da4ae9415
  modified: 2026-12-12T17:50:54.611Z
---

Results of an A/B analysis are taken from DECIMA (latest calculation: MCP `get_experiment_results`, BQ results mirror). Own BQ calculations only where DECIMA has no data: A/A between controls merged in SQL, mechanics (e.g. Gems per message), comparisons needing a definition DECIMA lacks, multiple-testing adjustment over DECIMA p-values.

Don't replace an immature pre-specified window metric (e.g. ARPU D30) with a shorter matured window (ARPU D14 only for early registrations) — it throws away observations. Use DECIMA's cumulative metrics over all registrations instead (randomization makes exposure time equal across groups), and state that the window is incomplete.

**Why:** user 2026-12-12 on 681: «так мы так еще больше потеряем наблюдений… Ты же за результатами в основном в десиму ходишь, а самостоятельные расчеты делаешь только тогда, когда в десиме данных нет?»

**How to apply:** at analysis start, freeze the DECIMA snapshot (ask the user to stop auto-update, save all result rows with calc_datetime into checks/), then list exactly which local calculations fill gaps. Related: [[analysis-rules-priority]], [[multiple-testing-policy]], [[analysis-timing]].

Same rule at design time: "map as in experiment X" means X's DECIMA config keys and roles unchanged (e.g. 664: arpu, cr2, spu, operations_credits_spent_per_user, msgs_per_reg, rr7_mature; cr1, cr_2_1msg, cr_2_5msg, rr14_mature — cumulative to cutoff). Don't swap in *_reg_7d window variants because a newer SQL template (702) offers them; MDE base must emulate the cumulative final cut. User 2026-12-14 on 704: «а зачем ты метрики в окне взял? … я ответил, что берем как у предыдущего экспа».

