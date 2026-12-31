---
title: "The Cutline"
description: "A no-frills reader for college scores, schedules, and the standings each sport is actually judged by — RPI for soccer, NET and Quadrants for basketball, records for football."
date: 2026-12-31
tags: ["app", "sports", "ncaa", "react"]
# Two pages carry this name on purpose. This one is the product someone
# visits; /sports/cutline/ is the Go monorepo behind it, written for
# operators and contributors. Each links to the other — keep that pair
# intact so neither reads as a duplicate of the other.
#
# The Cutline is NOT path-mounted on this apex. It has its own domain,
# thecutline.net, whose cert is held by the jk-sports-gateway Fly app.
# Link out absolutely; there is no /cutline/ route on jedi-knights.tech.
---

**Live at [thecutline.net](https://thecutline.net).**

## What it is

The Cutline is a reader for college sports. You open it, pick a sport and a division, and look at today's scores, a team's season, or the standings — and the standings you get are the ones that sport is actually judged by, rather than one generic table reused across every sport.

That is the whole product. There is no account, no feed, no comments, and nothing to dismiss before you can see the numbers.

## Who it's for

College sports superfans, with an emphasis on the plural. The people this is built for follow soccer, football, and basketball across D1, D2, and D3 — not one sport in one division. They want to follow a specific team's season, scan what happened across sports last night, and know where their team sits relative to the tournament cutoff.

If you only follow one team in one sport, a dozen sites serve you well. The Cutline is for the case they handle badly.

## The problem it solves

Each college sport judges its teams by a different number. Soccer uses RPI. Basketball uses NET, bucketed into Quadrants. Football leans on records and head-to-head. These are not stylistic preferences — they are the criteria selection committees actually apply.

Most sites do one of two things with that. They flatten everything into a single standings view, which quietly discards the sport-specific methodology that makes the number mean anything. Or they expose the real methodology but put it behind a subscription. Either way, the fan who wants to know whether their team is above the cutline has to go somewhere else and do the reasoning themselves.

The Cutline treats the cutoff as a thing worth showing directly. The conference-tournament cutline is a first-class view rather than a line implied somewhere below a table, and brackets project from current standings using each conference's own published tiebreaker procedure.

## What you can look at

- **Standings** — RPI for men's and women's soccer, NET and Quadrants for men's and women's basketball, records for football. Filter by division, and toggle overall / conference / non-conference where the sport supports it.
- **Scoreboard** — today's games or any date you ask for, across every supported sport and division, with broadcast and streaming details.
- **Conferences** — browsable by sport and division, including the conference-tournament bracket view with per-conference tiebreakers.
- **Teams** — per-team detail with roster, schedule, and season stats, deep-linkable.
- **Command palette** — `⌘K` fuzzy-searches every team and conference in whatever sport and division you're currently in.

Light and dark themes both ship, with contrast verified pair-by-pair in the test suite rather than eyeballed.

## Where the numbers come from

Three sources are parsed and reconciled daily: NCAA.com, ESPN's public API, and the athletic-department website of each supported program. That last one is the expensive part — athletic departments run a handful of different CMS platforms, so the parsers cover Sidearm Sports, WMT Digital, Presto Sports, WordPress, and Nuxt variants so a program's own schedule page can enrich what NCAA.com reports.

The team and conference registry is hand-curated and checked into source rather than scraped. Conference realignment gets handled by editing YAML and re-running ingest. At this size, a human curating the registry beats a scraper on accuracy, and accuracy is the entire value of the product.

Refresh is daily, run by a scheduled worker that precomputes RPI, warms the standings cache, and projects brackets ahead of the day's reads. Nobody waits on cold compute to see a table.

The site says plainly that it is not affiliated with the NCAA, ESPN, or any athletic department. That's a standing commitment, not fine print.

## Technical shape

| Layer | Stack |
|---|---|
| Frontend | Single-page app — Vite, React 19, TypeScript. Consumes the gateway only, never the services directly |
| Services | Three Go APIs — `catalog`, `standings`, `scoreboard` — behind a `gateway` BFF |
| Ingest | `cmd/ingest-worker` on Fly scheduled machines, daily cadence |
| Storage | One Postgres and one Redis, shared across the services |
| Hosting | Fly.io; `thecutline.net` and `www.thecutline.net` certs are held by `jk-sports-gateway` |
| State | URL-carried — sport, division, conference filter, date, and tab all live in the link |

That last row is how sharing works. There are no accounts, so a URL is the only thing that can carry context, which makes it worth getting right: a link you paste into a group chat lands the recipient on the exact view you were looking at, not the homepage.

The monorepo behind all of this is written up separately at [cutline](/sports/cutline/), which covers the services, the ingest pipeline, and the consolidation story for the three repos it replaces. If you want to pull this data into something of your own, [`cutline-go-sdk`](/sports/cutline-go-sdk/) is the supported client.

## Status

Live and free to read — no account, no paywall. The repo is [`jedi-knights/cutline`](https://github.com/jedi-knights/cutline), currently private.
