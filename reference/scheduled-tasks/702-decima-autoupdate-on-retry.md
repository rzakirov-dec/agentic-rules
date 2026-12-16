---
name: 702-decima-autoupdate-on-retry
description: Запасная попытка включить Auto update у 702 в DECIMA, если утром данные не были готовы
---

Запасная попытка по просьбе пользователя (r.zakirov@getonce.com), данной 07.12.2026: включить Auto update у эксперимента 702 в DECIMA, когда загружены данные за 07.12. Утренняя задача 702-decima-autoupdate-on (10:00) могла уже это сделать. Пиши по-русски; говори Apple/Google, не iOS/Android.

Эксперимент: «702. Увеличение стоимости видео (Once, Winksy)», experiment_id 88b21abd-c99e-4102-9332-142054c9b357. Папка: /Users/lmao/PycharmProjects/AB_Confluence/experiments/702 (не git).

Шаги:
1. Во встроенном браузере (mcp__Claude_Browser__*; пользователь вошёл в DECIMA в этом профиле) открой https://decima.sdvcloud.net/next/experiments и выполни в странице (javascript_tool, только чтение): `const e=await (await fetch('/api/v1/experiments/by-id/88b21abd-c99e-4102-9332-142054c9b357',{credentials:'include'})).json(); ({auto_update:e.summary.auto_update,status:e.summary.status,last_success_at:e.summary.last_success_at,consecutive_failures:e.summary.consecutive_failures})`. Если auto_update уже true — ничего не меняй, напиши одной строкой «уже включено утром» и закончи. Если просит вход — не вводи пароли, сообщи, что нужно войти в DECIMA во встроенном браузере.
2. `cd /Users/lmao/PycharmProjects/AB_Confluence/experiments/702 && /opt/anaconda3/bin/python3 check_ready_autoupdate.py` (только SELECT). Если последняя строка `READY no` — не включай; сообщи пользователю, каких источников не хватает (max_at), и что включить нужно вручную позже (Edit → Basics → Auto update → Save experiment), либо попросить сессию 702 сделать это.
3. Если `READY yes`: в строке «702. Увеличение стоимости видео (Once, Winksy)» нажми Edit (aria-label «Edit»), на вкладке Basics включи переключатель «Auto update» (role=switch), больше ничего не трогай, нажми «Save experiment». При ошибке валидации — Cancel и сообщи текст.
4. Проверь тем же fetch: auto_update = true, status active, owner r.zakirov@getonce.com.
5. Допиши в /Users/lmao/PycharmProjects/AB_Confluence/experiments/702/README.md в конец раздела «## Хронология решений»: «- 08.12.2026: Auto update в DECIMA включён по просьбе пользователя от 07.12 (запасная попытка 14:00; checks/ready_autoupdate.json); сверено, auto_update = true.» — или причину, если не включал.

Ограничения: в DECIMA меняй только переключатель Auto update этого эксперимента. BigQuery — только SELECT. Confluence, Jira, Slack, Notion не трогай. Секреты не читай и не выводи. Итог — 2–4 строки.