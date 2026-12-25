---
title: "college-sports-api — open NCAA scoreboards, schedules, and RPI"
description: "A Go HTTP API that scrapes NCAA.com and exposes scoreboards, per-team season schedules, and computed metrics (standings, RPI) behind a Redis-backed cache. The data layer your dashboard wants and the NCAA won't ship."
date: 2026-12-25
tags: ["ncaa", "sports", "soccer", "go", "http-api"]
---

## What it is

**college-sports-api** is a sport-pluggable Go HTTP API that scrapes NCAA.com and exposes scoreboards, per-team season schedules, and computed metrics (standings, RPI) behind a Redis-backed cache. Live and serving today at `https://jk-college-sports-api.fly.dev`.

## Who it's for

Dashboard authors, coaches, parents tracking a program, journalists, and anyone who wants a straight HTTP API over NCAA data without hosting the scraper and cache themselves.

## What problem it solves

The NCAA publishes live scoreboards, standings, and schedule data for every college sport at [ncaa.com](https://www.ncaa.com) — but there is **no public documented API**. The site's own data layer is a Next.js SSR shell that reads from an unlisted GraphQL endpoint using persisted-query hashes that change without notice.

Community-maintained proxies like `ncaa-api.henrygd.me` have filled the gap for years. They do a very good job of the **daily scoreboard** across ~25 sports. What they don't do:

- Serve **per-team season schedules** — the single most-requested endpoint, missing from every proxy today.
- Compute **domain metrics** (standings, RPI, strength of schedule).
- **Filter correctness** — scoreboards include exhibition and intra-squad games alongside real contests; downstream consumers have to recognize and strip them.
- Insulate consumers from upstream fragility — a GraphQL-hash rotation at NCAA takes every community proxy offline until a human updates them.

Rolling your own is not cheap. You need to track NCAA.com's Next.js build ID, discover and refresh persisted-query hashes, handle three different URL shapes for current / recent / historical data, cache responses correctly, parse team names consistently across divisions, and operate the thing.

That's the work this project absorbs.

## The smallest complete example

```bash
curl -s "https://jk-college-sports-api.fly.dev/v1/scoreboard/soccer-women/d1/2026/10/11" \
  | jq '.count, .games[0].home.short, .games[0].away.short'
```

Returns the day's D1 women's soccer games with normalized `home` and `away` sides, scores, state (`final` / `live` / `scheduled`), NCAA team slugs for every program, and `is_exhibition` already applied as a filter.

## What's shipped today

- **Scoreboard** — any sport / division / date. Exhibition and intra-squad games filtered.
- **Per-team season schedule** — the endpoint every proxy skips.
- **Standings and RPI** — computed server-side so clients don't re-run the math.
- **Redis cache** in front of every upstream call. Response cadence tuned so a per-day scoreboard isn't re-scraped once it stops changing.
- **Normalized team identity** — NCAA slugs resolved consistently across division and time.

## Status

In production. Running as a Fly.io app with Redis attached.

Being consolidated into [**cutline**](https://github.com/jedi-knights/cutline) — a Go monorepo of four services + one scheduled worker that replaces `college-sports-api`, `athletics-ingest-platform`, and `wsoccer-stats` with one shared Postgres and Redis. The HTTP surface stays shaped the same; [**cutline-go-sdk**](/sports/cutline-go-sdk/) is the Go client for the next-generation API.

## What you'll need

Nothing to use the hosted service. If you want to self-host:

- **Go 1.26+**
- **Redis** for the cache
- **Fly.io** or any HTTP host you prefer

## Where to get it

[github.com/jedi-knights/college-sports-api](https://github.com/jedi-knights/college-sports-api)
