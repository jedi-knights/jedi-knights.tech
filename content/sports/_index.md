---
title: "Sports"
description: "A plain-English tour of the sports-data MCP servers we've built — connect Claude to live scores, standings, schedules, and analytics."
date: 2026-12-16
---

## What this section is about

This part of the site covers the sports-data tools we've built so that **live sports data is easy to reach** — whether you want an AI assistant like Claude to answer today's questions, a Go client to pull standings into a dashboard, or a direct HTTP endpoint you can curl from anywhere. Today's standings, last night's scores, a team's upcoming schedule, how a club is doing in its conference right now. Most of it lives on [GitHub](https://github.com/jedi-knights): the MCP servers, `college-sports-api`, and `cutline-go-sdk` are MIT-licensed, and [`wsoccer-stats`](wsoccer-stats/) is public to read but carries no license. The `cutline` monorepo behind [thecutline.net](https://thecutline.net) is private. The service itself is [free to read](/apps/cutline/) — no account, no paywall.

The work spans youth, college, and pro — one youth-soccer server ([ECNL and ECRL](jk-mcp-ecnl/)) came first because that's where the original frustration was, and the sibling servers for women's and men's pro leagues grew out of the same engineering once the shape of a sports MCP was settled. The NCAA stack ([college-sports-api](college-sports-api/), [cutline-go-sdk](cutline-go-sdk/)) sits on top of a separate scraper-and-cache layer because NCAA.com has no public API of its own.

## A quick vocabulary for newcomers

- **AI assistant** — a chat tool like [Claude](https://claude.ai) that you ask questions in plain English.
- **Knowledge cutoff** — the date past which an AI assistant has no information. Anything that happened after the cutoff is invisible to it unless a tool fetches the fact.
- **MCP (Model Context Protocol)** — a standard way to plug external tools into an AI assistant. An MCP server is one of those plugs. Once connected, the assistant can call the tools inside it to pull in live data.
- **Tool** — a single capability inside a server. `get_standings`, `get_scoreboard`, and `get_team_schedule` are three typical tools.

If you want the short version: an MCP server fixes the "I don't know, my training data stops in [date]" answer by letting the assistant look things up.

## What's in this section

The MCP servers come in two shapes, and it matters before you pick one. **Two are hosted** — `jk-mcp-ecnl` and `jk-mcp-nwsl` answer at a public URL, so you add one line to your MCP client config and you're done. **The other five you run yourself**: clone the repo, start the server, point your client at the local process. Nothing is missing from the self-hosted ones; they just have no endpoint we pay to keep warm. Each entry below says which it is.

### Youth soccer

- [**jk-mcp-ecnl**](jk-mcp-ecnl/) — live **ECNL** (Elite Clubs National League) and **ECRL** data: schedules, standings, results, teams, clubs, and RPI ratings, for both boys and girls, every conference, every age group. Hosted as a public endpoint — no install required.

### Women's pro soccer

- [**jk-mcp-nwsl**](jk-mcp-nwsl/) — live **NWSL** (National Women's Soccer League) data: scores, standings, rosters, player and team stats, historical seasons, award articles. Hosted as a public endpoint.
- [**jk-mcp-wsl**](jk-mcp-wsl/) — **Women's Super League** (England). Teams, matches, standings, rosters, and schedule-strength analytics for the 14-team English top flight. Run it yourself.
- [**jk-mcp-usls**](jk-mcp-usls/) — **USL Super League**. Teams, matches, standings, rosters, and analytics for the U.S. women's league that kicked off in 2024. Run it yourself.

### Men's pro soccer

- [**jk-mcp-mls**](jk-mcp-mls/) — **Major League Soccer**. 11 tools across live data and schedule-strength analytics, with Eastern and Western Conference standings. Run it yourself.
- [**jk-mcp-epl**](jk-mcp-epl/) — **English Premier League**. 12 tools: ESPN-backed league data plus a Pulselive/Opta feed for richer player registrations (shirt number, positional detail, Opta IDs). Run it yourself.

### American football

- [**jk-mcp-nfl**](jk-mcp-nfl/) — live NFL data, advanced analytics (EPA, success rate, red-zone efficiency), betting splits (ATS, O/U, situational), and kickoff weather. 22 tools across four free data sources. Run it yourself.

### NCAA — direct APIs and SDKs

The NCAA coverage sits outside the MCP line because NCAA.com has no public API; we built the data layer ourselves.

- [**college-sports-api**](college-sports-api/) — a Go HTTP API that scrapes NCAA.com and exposes scoreboards, per-team season schedules, standings, and RPI behind a Redis cache. Live at `jk-college-sports-api.fly.dev`. Being consolidated into cutline.
- [**cutline-go-sdk**](cutline-go-sdk/) — the Go client for [The Cutline](https://thecutline.net). Standings, scoreboards, conferences, player career journeys, conference tournament brackets. Instrumented for OpenTelemetry.
- [**cutline**](cutline/) — the Go monorepo behind The Cutline. Four services + one scheduled worker. The consolidation target for college-sports-api, athletics-ingest-platform, and wsoccer-stats.
- [**wsoccer-stats**](wsoccer-stats/) — desktop viewer for NCAA D1 women's soccer (Tauri + React). Fresh scaffold today; being folded into the cutline platform.

### The underlying SDK family

Hexagonal-Python SDKs that back the MCP servers above and are reusable outside the MCP context. These are library repos — most visitors won't need them directly, but they're the seams if you want to build your own tool over the same data sources:

- [`jk-soccer-core`](https://github.com/jedi-knights/jk-soccer-core) — the base soccer module every sibling SDK depends on.
- [`jk-soccer-ecnl`](https://github.com/jedi-knights/jk-soccer-ecnl) — ECNL and ECRL youth soccer.
- [`jk-soccer-nwsl`](https://github.com/jedi-knights/jk-soccer-nwsl) — NWSL.
- [`jk-soccer-mls`](https://github.com/jedi-knights/jk-soccer-mls) — MLS.
- [`jk-soccer-usl`](https://github.com/jedi-knights/jk-soccer-usl) — USL leagues.
- [`jk-soccer-ncaa`](https://github.com/jedi-knights/jk-soccer-ncaa) — NCAA.
- [`jk-soccer-wpsl`](https://github.com/jedi-knights/jk-soccer-wpsl) — WPSL (summer semi-pro).
- [`jk-soccer-ga`](https://github.com/jedi-knights/jk-soccer-ga) — Girls Academy (youth, parallel to ECNL).
- [`jk-soccer-soccerwire`](https://github.com/jedi-knights/jk-soccer-soccerwire) + [`jk-soccer-topdrawer`](https://github.com/jedi-knights/jk-soccer-topdrawer) — the two recruiting-news adapters.
- [`rpi`](https://github.com/jedi-knights/rpi) — the shared Go module for RPI computation.

## Where this is going

NCAA coverage is actively consolidating into the [**cutline**](cutline/) monorepo described above. The public API surface stays shaped the same, and [`cutline-go-sdk`](cutline-go-sdk/) is the forward-compatible Go client.

An NCAA MCP server is planned on top once the catalog and standings surfaces stabilize; the underlying `jk-soccer-ncaa` SDK is in place. Expect international competitions and deeper analytics to follow — all of it hexagonal-Python with one SDK layer per data source so the data access is reusable outside the MCP context too.

If you'd like to follow along or contribute, everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
