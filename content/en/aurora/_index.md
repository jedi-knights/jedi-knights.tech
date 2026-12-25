---
title: "Aurora"
description: "A unified personal space for thought, journaling, and planning — where each mode feels like its own app, yet everything stays connected."
date: 2026-12-25
---

## What this section is about

**Aurora** is a personal-productivity app. One place for the things that usually live in three: thinking, journaling, and planning. Each mode feels like its own app from inside — thinking is a canvas, journaling is a stream, planning is a schedule — but they share one underlying store, so a plan can reference a journal entry, a journal entry can link back to the canvas it came out of, and nothing has to be re-filed every time you switch mode.

Lives on [GitHub](https://github.com/jedi-knights/aurora) — **commercial, source-available, not open-sourced**. The repo is public to read but the app is intended as a paid product; the self-build instructions in the repo exist for transparency about how it's built, not as a license to redistribute it.

## A quick vocabulary for newcomers

- **Mode** — in Aurora, a way of looking at the same underlying content. "Thinking" mode lays things out on a canvas; "Journaling" mode lays them out chronologically; "Planning" mode lays them out on a schedule. Switching modes doesn't move or copy anything.
- **PKM (Personal Knowledge Management)** — the category Aurora sits in. Obsidian, Logseq, Roam Research, Notion are all in this category. Aurora's bet is that the three modes above are the three you actually use, and that a unified app beats three specialized ones once you measure the context-switching cost.
- **Local-first** — data lives on your machine; cloud sync is additive, not required. Aurora is local-first by construction.

## What's shipped today

- **Thinking mode** — an infinite canvas with cards, arrows, and groups. Zoom + pan. Markdown in every card.
- **Journaling mode** — a daily chronological stream. Same cards as thinking mode; different presentation.
- **Planning mode** — a schedule view with cards pinned to dates + times. Drag to reschedule.
- **Shared store** — every card is one document regardless of mode. Edit it in journaling, see the edit in thinking + planning immediately.
- **Local-first storage** — on-disk, SQLite-backed, no server required.

## Who it's for

People who've bounced between a whiteboard app (Freeform, Miro), a journaling app (Day One, standard markdown), and a planner (Todoist, Fantastical) and wished the three would stop re-filing the same thought three times.

## What you'll need

A desktop computer. See the repo for current platform support and the self-build instructions.

## Where to get it

[github.com/jedi-knights/aurora](https://github.com/jedi-knights/aurora)
