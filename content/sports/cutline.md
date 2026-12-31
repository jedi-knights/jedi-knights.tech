---
title: "cutline"
description: "Four services plus a scheduled worker that make up the Cutline sports-data platform — the consolidation target for college-sports-api, athletics-ingest-platform, and wsoccer-stats."
date: 2026-12-25
tags: ["ncaa", "sports", "go", "platform", "monorepo"]
# Two pages carry this name on purpose. This one is the monorepo, written
# for operators and contributors; /apps/cutline/ is the product someone
# visits. Each links to the other — keep that pair intact so neither reads
# as a duplicate of the other.
---

## What it is

**cutline** is the Go monorepo for the sports-data platform behind [The Cutline](https://thecutline.net). Four long-running services plus one scheduled worker, sharing one Postgres and one Redis.

It's the consolidation target for the three repos it replaces: `college-sports-api`, `athletics-ingest-platform`, and `wsoccer-stats`.

## Who it's for

Operators and contributors who want to understand or extend the platform. If you just want to **consume** the API, use [cutline-go-sdk](cutline-go-sdk/) — the SDK is the supported interface, not the services directly. If you want the product rather than the plumbing, [The Cutline](/apps/cutline/) describes what the thing actually does.

## The five processes

| Process | Purpose |
|---|---|
| `cmd/scoreboard` | Live NCAA.com scoreboard proxy — stateless, Redis cache in front. The successor to `college-sports-api`. |
| `cmd/catalog` | Programs, teams, conferences reference data. |
| `cmd/standings` | NCAA RPI and conference standings. |
| `cmd/gateway` | Web UI + aggregation BFF. The surface everything from the frontend to the SDK hits. |
| `cmd/ingest-worker` | Scheduled scrapers for per-program official sites. |

## Day-one scope

**Sport:** D1 women's soccer (seed data in `seed/d1-wsoc.yaml`). The architecture is sport- and division-pluggable from day one; empty seeds for others get filled in as data sources land.

## Data-fidelity tiering

Every shipped league carries a **`DataFidelity` tier** that decides which surfaces the SPA renders:

| Tier | What ships | Example leagues |
|---|---|---|
| `espn-full` | Standings + fixtures + teams + logos + identity rosters | USL Super League, WSL, Liga F, Première Ligue, MLS, Eredivisie, UEFA Champions League / Europa / Conference / Women's CL |
| `licensed` | ESPN-full + per-player season stats (Opta / Stats Perform shape) | NWSL (via `nwslsdp` adapter) |
| `wikipedia-standings` | Standings + per-round results only; no logos, no rosters, CC-BY-SA credit line | Frauen-Bundesliga, Serie A Femminile, Damallsvenskan |

The three Wikipedia-tier leagues ended up there after a deep probe (2026-11-17) of every reachable data source — official federation sites, third-party aggregators, community open-data projects, mobile-app backends, and hydration-payload inspection of every SPA shell. **No shippable free REST API exists for any of them today** (DFB's REST layer covers men's data only; FIGC and Lega Serie A serve HTML-only; the Swedish FA's public domains don't expose the right routes). Wikipedia + a CC-BY-SA credit line is the honest answer until someone opens a federation API.

## Status

Active. Day-one sport is D1 women's soccer; broader sports and divisions queue behind the catalog build-out.

## Licensing

**Commercial, source-available, not open-sourced.** The cutline monorepo powers [The Cutline](https://thecutline.net), a for-profit platform; the repo is public to read but not licensed for reuse. If you want to **consume** data from The Cutline, [`cutline-go-sdk`](cutline-go-sdk/) is the MIT-licensed Go client. If you want to understand how the platform is built, the code on GitHub is the authoritative answer — just don't fork and redeploy.

## What you'll need

- **Go 1.26+**
- **PostgreSQL + Redis** (one instance each for the whole monorepo)
- **Taskfile.dev** for the `task build` / `task test` / `task lint` entry points

## Where to get it

[github.com/jedi-knights/cutline](https://github.com/jedi-knights/cutline)
