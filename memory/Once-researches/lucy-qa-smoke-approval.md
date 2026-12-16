---
name: lucy-qa-smoke-approval
description: "Standing user approval (27.11.2026) to send Lucy smoke-test messages as the user, only in Slack #lucy-qa"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 6f0abb57-7f3d-4504-a8a3-1fdec2052972
  modified: 2026-11-27T14:24:12.748Z
---

Пользователь 27.11.2026 ответил «Да, и дальше без вопроса»: сессия-тестировщик Lucy может слать сообщения от его имени в закрытый канал `#lucy-qa` (C0CMEBHCS0N) для прогонов smoke по запросу диспетчера Lucy — без отдельного вопроса каждый раз. Только этот канал, только сценарии набора (`once_lucy/testing`, `lt.py slack-plan`), до отмены пользователем.

**Why:** гейт перед каждой загрузкой персонажа/навыков/базы в Lucy; спрашивать каждый прогон — лишнее трение.

**How to apply:** личка, другие каналы, произвольные тексты — по-прежнему только с отдельным «да». Если пользователь отзовёт — удалить эту память. Связано с [[lucy-dispatcher]].
