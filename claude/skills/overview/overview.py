#!/usr/bin/env python3
"""Короткий обзор общей доски диспетчеров по выгрузке карточек.

Карточки выгружает `ArtifactData` (`list`, коллекция `cards`, `out_dir`) — по файлу JSON на карточку.
Скрипт ничего не пишет и никуда не ходит.

    python3 overview.py --cards ПАПКА [--registry PATH] [--today ГГГГ-ММ-ДД] [--since ГГГГ-ММ-ДД]
"""
from __future__ import annotations

import argparse
import datetime as dt
import glob
import json
import os
import re
import sys

DEFAULT_REGISTRY = os.path.expanduser("~/.claude/dispatcher/registry.json")
ACTIVE = {"you", "blocked", "work", "question", "review"}


def load_cards(folder: str) -> list[dict]:
    cards = []
    for p in sorted(glob.glob(os.path.join(folder, "**", "*.json"), recursive=True)):
        with open(p, encoding="utf-8") as f:
            d = json.load(f)
        d = d.get("data", d) if isinstance(d, dict) else {}
        d["_id"] = os.path.basename(p)[:-5]
        cards.append(d)
    return cards


def date(s) -> dt.date | None:
    if isinstance(s, str) and re.match(r"\d{4}-\d{2}-\d{2}", s):
        try:
            return dt.date.fromisoformat(s[:10])
        except ValueError:
            return None
    return None


def short(text: str, limit: int = 110) -> str:
    text = " ".join(str(text).split())
    return text if len(text) <= limit else text[: limit - 1].rstrip() + "…"


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--cards", required=True, help="папка с выгрузкой карточек")
    ap.add_argument("--registry", default=DEFAULT_REGISTRY)
    ap.add_argument("--today")
    ap.add_argument("--since", help="«Сделано» с этой даты, по умолчанию со вчера")
    a = ap.parse_args()

    today = dt.date.fromisoformat(a.today) if a.today else dt.datetime.now(dt.timezone.utc).date()
    since = dt.date.fromisoformat(a.since) if a.since else today - dt.timedelta(days=1)
    with open(os.path.expanduser(a.registry), encoding="utf-8") as f:
        reg = json.load(f)
    disp = {d["name"]: d for d in reg["dispatchers"]}
    board_url = reg["board"]

    def board(c: dict) -> str:
        return c.get("board") or "Децима"

    def link(c: dict) -> str:
        d = disp.get(board(c))
        out = f"→ [{board(c)}](#{d['session']})" if d else f"→ {board(c)}"
        m = re.search(r"(local_[0-9a-f-]+)", c.get("sessionLink") or "")
        if m and c.get("session"):
            out += f" · [{c['session']}](#{m[1]})"
        return out

    def label(c: dict) -> str:
        tag = f"{c['tag']} · " if c.get("tag") else ""
        return f"{board(c)} · {tag}{short(c.get('title') or 'без названия')}"

    def kind(c: dict) -> str:
        s = c.get("status")
        if s == "blocked":
            return f"ждём {c.get('waiting') or '?'} — "
        if s in {"work", "question", "review"}:
            return "в работе — "
        return ""

    cards = load_cards(a.cards)
    if not cards:
        print(f"Карточек нет или выгрузка пуста. Доска: {board_url}")
        return 0

    far = dt.date.max
    active = [c for c in cards if c.get("status") in ACTIVE]
    late = sorted((c for c in active if date(c.get("due")) and date(c["due"]) < today), key=lambda c: c["due"])
    soon = sorted((c for c in active if date(c.get("due")) and 0 <= (date(c["due"]) - today).days <= 1),
                  key=lambda c: c["due"])
    hot = {c["_id"] for c in late + soon}
    waiting = sorted((c for c in cards if c.get("status") == "you" and c["_id"] not in hot),
                     key=lambda c: date(c.get("due")) or far)
    blocked = sorted((c for c in cards if c.get("status") == "blocked" and c["_id"] not in hot),
                     key=lambda c: date(c.get("waitingSince")) or far)
    work = [c for c in cards if c.get("status") in {"work", "question", "review"}]
    done = sorted((c for c in cards if c.get("status") in {"done", "shipped"}
                   and (date(c.get("updated")) or dt.date.min) >= since),
                  key=lambda c: c.get("updated") or "", reverse=True)
    stale = sorted({board(c) for c in active if (date(c.get("updated")) or today) < today - dt.timedelta(days=2)})

    out = [f"**Обзор · {today:%d.%m}** · [доска]({board_url})", ""]
    n = 0
    if soon:
        out.append("**🔥 Сегодня и завтра**")
        for c in soon:
            n += 1
            d = (date(c["due"]) - today).days
            out.append(f"{n}. {'сегодня' if d == 0 else 'завтра'} · {kind(c)}{label(c)} {link(c)}")
        out.append("")
    if late:
        out.append("**⏰ Просрочено**")
        for c in late:
            n += 1
            d = date(c["due"])
            out.append(f"{n}. {d:%d.%m}, {(today - d).days} дн. · {kind(c)}{label(c)} {link(c)}")
        out.append("")
    out.append("**Ждёт тебя**" + ("" if waiting else " — больше ничего"))
    for c in waiting:
        n += 1
        d = date(c.get("due"))
        lead = f"{d:%d.%m}" if d else "без срока"
        out.append(f"{n}. {lead} · {label(c)} {link(c)}")
    out.append("")
    if blocked:
        out.append("**Ждём других**")
        for c in blocked:
            s, due = date(c.get("waitingSince")), date(c.get("due"))
            extra = (f"с {s:%d.%m}" if s else "с ?") + (f", срок {due:%d.%m}" if due else "")
            out.append(f"- **{c.get('waiting') or '?'}** ({extra}) · {label(c)} {link(c)}")
        out.append("")
    per: dict[str, int] = {}
    for c in work:
        per[board(c)] = per.get(board(c), 0) + 1
    out.append("**В работе:** " + (" · ".join(f"{b} {k}" for b, k in sorted(per.items())) or "ничего"))
    if done:
        out.append(f"**Сделано с {since:%d.%m}:** " + "; ".join(short(label(c), 80) for c in done))
    if stale:
        out.append("")
        out.append("⚠ Карточки в работе давно не обновлялись: " + ", ".join(
            f"[{b}](#{disp[b]['session']})" if b in disp else b for b in stale) + " — спроси статус у диспетчера.")
    print("\n".join(out))
    return 0


if __name__ == "__main__":
    sys.exit(main())
