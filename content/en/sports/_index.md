---
title: "Sports"
description: "A plain-English tour of the sports-data MCP servers we've built — connect Claude to live scores, standings, schedules, and analytics."
date: 2026-12-16
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
menu: main
---

## What this section is about

This part of the site covers the sports-data tools we've built so that **AI assistants like Claude can answer today's questions** — today's standings, last night's scores, a team's upcoming schedule, how a club is doing in its conference right now. Everything here is free, open source, and lives on [GitHub](https://github.com/jedi-knights).

The work is anchored in our youth-sports origin: the first server covers [ECNL and ECRL](jk-mcp-ecnl/) youth soccer, which is directly on the collective's founding mission. The sibling servers for pro and college leagues share the same engineering.

## A quick vocabulary for newcomers

- **AI assistant** — a chat tool like [Claude](https://claude.ai) that you ask questions in plain English.
- **Knowledge cutoff** — the date past which an AI assistant has no information. Anything that happened after the cutoff is invisible to it unless a tool fetches the fact.
- **MCP (Model Context Protocol)** — a standard way to plug external tools into an AI assistant. An MCP server is one of those plugs. Once connected, the assistant can call the tools inside it to pull in live data.
- **Tool** — a single capability inside a server. `get_standings`, `get_scoreboard`, and `get_team_schedule` are three typical tools.

If you want the short version: an MCP server fixes the "I don't know, my training data stops in [date]" answer by letting the assistant look things up.

## What's in this section

### Youth soccer

- [**jk-mcp-ecnl**](jk-mcp-ecnl/) — live **ECNL** (Elite Clubs National League) and **ECRL** data: schedules, standings, results, teams, clubs, and RPI ratings, for both boys and girls, every conference, every age group. Hosted as a public endpoint — no install required.

### Women's pro soccer

- [**jk-mcp-nwsl**](jk-mcp-nwsl/) — live **NWSL** (National Women's Soccer League) data: scores, standings, rosters, player and team stats, historical seasons, award articles. Hosted as a public endpoint.
- [**jk-mcp-wsl**](jk-mcp-wsl/) — **Women's Super League** (England). Teams, matches, standings, rosters, and schedule-strength analytics for the 14-team English top flight.
- [**jk-mcp-usls**](jk-mcp-usls/) — **USL Super League**. Teams, matches, standings, rosters, and analytics for the U.S. women's league that kicked off in 2024.

### Men's pro soccer

- [**jk-mcp-mls**](jk-mcp-mls/) — **Major League Soccer**. 11 tools across live data and schedule-strength analytics, with Eastern and Western Conference standings.
- [**jk-mcp-epl**](jk-mcp-epl/) — **English Premier League**. 12 tools: ESPN-backed league data plus a Pulselive/Opta feed for richer player registrations (shirt number, positional detail, Opta IDs).

### American football

- [**jk-mcp-nfl**](jk-mcp-nfl/) — live NFL data, advanced analytics (EPA, success rate, red-zone efficiency), betting splits (ATS, O/U, situational), and kickoff weather. 22 tools across four free data sources.

### College soccer

- [**jk-mcp-ncaa-soccer**](jk-mcp-ncaa-soccer/) — NCAA men's and women's soccer scoreboards across Divisions I–III, with locally computed NCAA RPI breakdowns.

## Where this is going

Expect more leagues (women's college soccer stat depth, more international competitions) and more analytics shared across the family — all of it hexagonal-Python with one SDK layer per data source. The underlying SDKs are separate repos ([`jk-soccer-core`](https://github.com/jedi-knights/jk-soccer-core), [`jk-soccer-ecnl`](https://github.com/jedi-knights/jk-soccer-ecnl), [`jk-soccer-nwsl`](https://github.com/jedi-knights/jk-soccer-nwsl), [`jk-soccer-ncaa`](https://github.com/jedi-knights/jk-soccer-ncaa), [`jk-soccer-mls`](https://github.com/jedi-knights/jk-soccer-mls)) so the data access is reusable outside the MCP context too.

If you'd like to follow along or contribute, everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
