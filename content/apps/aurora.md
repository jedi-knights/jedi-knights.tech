---
title: "Aurora"
description: "A personal space for thought, journaling, and planning. Capture a line, expand it into an entry, promote it into a task — three modes over one store, with nothing retyped."
date: 2026-12-31
tags: ["app", "productivity", "next.js"]
# This page is the write-up; /aurora/ is the product. The gateway routes that
# prefix to the jk-aurora Fly app, so Hugo cannot own it — content/aurora/ was
# deleted in 75b2a96 for exactly that reason. Link out with absolute /aurora/.
---

**Live at [jedi-knights.tech/aurora](/aurora/).**

## What it is

Aurora is a personal workspace for people who capture a lot of small ideas throughout the day. You write a line and hit enter. Later, that line can become a journal entry, or a task with a date on it — and at no point do you retype it or copy it between apps.

It presents as three modes: **Thoughts**, **Journals**, and **Planning**. Each is its own view, with its own rhythm, but they sit on top of the same content. The pitch is in the shape: most people already run a capture app, a writing app, and a to-do app, and pay the tax of moving things between them by hand.

## Who it's for

Someone whose ideas arrive faster than they can be filed — in the middle of a commute, a meeting, a run — and who has learned not to trust that they'll remember. If your notes app has four hundred orphaned lines in it because filing each one properly was never worth the effort, that's the gap Aurora is aimed at.

It assumes you write more than you organize, and it's built so that organizing is something you do *later*, to the subset that turned out to matter.

## The problem it solves

Capture is already cheap. Every phone ships with somewhere to type a line, and the good capture apps are very good.

What stays expensive is **everything after capture**. A thought that deserves more attention has to be retyped into a journal. A thought that's really a commitment has to be retyped into a to-do app, usually losing the context that made it worth keeping. The friction isn't in writing the idea down — it's in the fact that moving it forward means handling it a second and third time, by hand, across tools that don't know about each other.

Aurora's answer is to keep one store underneath and change the view instead of the data. A thought flagged this week shows up as a starter when you sit down to write. A thought that's really a task gets promoted to one with its original context attached. Nothing is re-entered, because nothing ever moved.

## The three modes

- **Thoughts** — a single input, timestamped and tagged. Write a line, hit enter, keep going. The ones that matter come back later as journal starters or planning seeds.
- **Journals** — longer entries, organized by date and topic. Bring in the thoughts you flagged this week, write them up, and let the archive grow.
- **Planning** — todos and events against a date. Promote a thought into a task without losing its context or copy-pasting between apps.

## Where your data lives

Your writing stays in your browser. Aurora does not send it to a server.

That is worth stating plainly because it is unusual for a hosted, signed-in product, and because it cuts both ways. You get a workspace that cannot leak your private journal from a database you don't control. You also get the constraints that come with browser storage: your entries live on the device that wrote them, and clearing site data clears them.

The sign-in is real — an OIDC flow against this site's own [identity platform](/identity/identity-platform-go/), the same account that works across everything else here — but it gates *access to the app*, not access to your content. Those are two separate things in Aurora's design, and the account is the one that's on the server.

## Technical shape

Only the frontend ships today. The repo also carries four backend services — identity, thoughts, journals, and planning, hexagonal Go and Node over MongoDB and Postgres — but the deployed artifact builds `frontend/Dockerfile` alone, which is why storage is browser-local rather than synced. Server-side persistence is the obvious next step and the reason that backend exists.

| Layer | Stack |
|---|---|
| Frontend | Next.js (App Router, standalone output), `NEXT_BASE_PATH=/aurora` baked at build time |
| Identity | Auth.js v5 middleware gate; OIDC authorization-code flow against [`identity-platform-go`](/identity/identity-platform-go/) |
| Storage | Browser-side; no server-side persistence of entries |
| Hosting | Fly.io (`jk-aurora`), private app with no public IP, primary region `iad` |
| Routing | [`api-gateway`](/services/api-gateway/) owns the public `/aurora` prefix and forwards to `jk-aurora.internal:3000` over 6PN |
| Machine | `shared-cpu-1x` / 512 MB, `min_machines_running = 1` |

The warm-machine pin is deliberate. A private Fly app that scales to zero makes the first visitor after an idle period absorb a 500–1500 ms cold start; keeping one instance pinned with a suspend policy puts wake-up at roughly 200 ms instead. For a product whose whole promise is "write a line and hit enter," a cold start is the one latency you cannot spend.

One wrinkle worth recording: the OIDC issuer and the app's own URL are deliberately different values. The issuer has to match the `issuer` claim in the discovery document, which is the auth server's hostname — not Aurora's. `AUTH_URL` is Aurora's user-facing URL and is what Auth.js uses to build callback URLs. Setting both to the same thing breaks the flow in a way that is tedious to diagnose.

## Status

Live, with a seven-day free trial and no credit card to start. The repo is [`jedi-knights/aurora`](https://github.com/jedi-knights/aurora), currently private — commercial, not open-sourced.
