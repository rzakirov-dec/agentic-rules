---
name: ab-667-desktop-harm-check
description: One-off read-only harm check of experiment 667 Desktop slice on mature 7-day windows
---

Эксперимент 667 «Убрать локацию с карточек» (Once, App+Web, DECIMA experiment_id d3cc5944-67ea-4653-88b4-3564fef758b5). Рабочая папка: /Users/lmao/PycharmProjects/AB_Confluence/experiments/667 — сначала прочитай README.md (разделы «Незапланированный промежуточный взгляд (21.11.2026…)» и «A/A»), 667.yaml (decision_conditions).

Задача: только проверка на вред по срезу Desktop, по запросу пользователя от 21.11.2026 («да, проверь» — перепроверить Desktop на зрелых 7-дневных окнах около 07.12). Это незапланированный взгляд только на вред: успех не объявлять, план итогового анализа не менять.

Что сделать (всё только чтение):
1. Последний расчёт DECIMA из BigQuery: python3 bq.py sql/interim_results.sql (запрос уже есть; выгружает все метрики и срезы последнего calc_datetime в checks/interim_results.json; перед запуском переименуй старый checks/interim_results.json в checks/interim_results_20261121.json, чтобы не потерять). Сравни срезы {"decision_scope":"once","source":"Desktop"} и {"decision_scope":"once"}: cr2_reg_7d, arpu_reg_7d, cr2, cr2_cr, rr1_mature, rr7_mature, total_active_days_per_user, cr_2_1msg, msgs_per_reg — lift, 95% ДИ, p; BH внутри среза; сравни с картиной 21.11 (в README: Desktop CR2 −23,8% p=0,027; CR в покупку Gems −41% p=0,005; Return Rate 1 −12,8%; активные дни −12,3%; ARPU −39,5% p=0,08; BH min q=0,20).
2. python3 aa_check.py (тест против каждого контроля отдельно и Control 1 против Control 2 по Desktop; около 80 ГБ BigQuery, только SELECT, агрегаты без ID) — сигнал реальный, если вред против обоих контролей и A/A чистый.
3. Порог вреда: ухудшение с p < 0,001 по CR2 7d, ARPU 7d или Return Rate на Desktop (или на всём Once) — тогда это основание обсудить с пользователем остановку/откат на Desktop. Иначе — продолжать.
4. Допиши в README.md раздел «Проверка Desktop 07.12.2026» (данные, числа со ссылками на файлы, вывод). Ничего не меняй в DECIMA, Confluence, Jira, Slack, BigQuery (только SELECT). ID пользователей в файлы не писать. Секреты не выводить.
5. Итог пользователю по-русски, коротко: есть ли вред на Desktop (да/нет, какие метрики, p), подтверждается ли против обоих контролей, рекомендация (продолжать / обсудить остановку на Desktop).