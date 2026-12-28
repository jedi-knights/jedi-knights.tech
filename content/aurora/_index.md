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
- **Shared store** — the three modes read and write the same underlying documents. An edit in one mode is visible immediately in the others; no sync step, no re-filing.

## Status

Aurora is **in development**, not yet published. The modes below are built out in the repo but the app isn't hosted anywhere a user can visit yet — the next milestone is standing it up behind the [identity-platform-go](/identity/identity-platform-go/) authorization server and deploying the service tier.

## What's built so far

- **Thinking mode** — an infinite canvas with cards, arrows, and groups. Zoom + pan. Markdown in every card.
- **Journaling mode** — a daily chronological stream. Same cards as thinking mode; different presentation.
- **Planning mode** — a schedule view with cards pinned to dates + times. Drag to reschedule.
- **Shared store** — every card is one document regardless of mode. Edit it in journaling, see the edit in thinking + planning immediately.
- **Service tier** — a Next.js frontend and a small set of Node service processes (identity, thoughts, journals, planning) backed by PostgreSQL, MongoDB, and Redis. All four services are implemented; the API gateway in front of them and the production deployment are still to come.

## Who it's for

People who've bounced between a whiteboard app (Freeform, Miro), a journaling app (Day One, standard markdown), and a planner (Todoist, Fantastical) and wished the three would stop re-filing the same thought three times.

## Where to get it

[github.com/jedi-knights/aurora](https://github.com/jedi-knights/aurora)
