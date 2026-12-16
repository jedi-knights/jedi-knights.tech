---
title: "jk-mcp-nfl — live NFL data, analytics, and betting splits for Claude"
description: "An MCP server that gives Claude live NFL data plus advanced analytics, betting splits, and kickoff weather — across 22 tools and four free data sources."
date: 2026-12-16
tags: ["mcp", "sports", "nfl"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**jk-mcp-nfl** is an MCP server that plugs into Claude and gives it live access to the NFL: teams, scores, standings, schedules, rosters, injuries, advanced stats (EPA, success rate, red-zone efficiency), betting splits (ATS, O/U, situational), and kickoff weather.

22 read-only tools across four free data sources. 21 of them require no API key; one optional tool adds live sportsbook lines if you set an Odds API key.

## Who it's for

Fans who want more than a scores page; analysts who want to compare the EPA and success-rate numbers behind the record; bettors who want to see ATS splits without paying for a subscription; anyone who wants kickoff weather for an outdoor game before Sunday.

## What you can ask

- **League data:** "List all NFL teams." · "What were the scores last Sunday?" · "How are the current NFL standings?"
- **Schedules and head-to-head:** "Show me the Chiefs' full schedule." · "What's the recent head-to-head between the Chiefs and Bills?"
- **Rosters and injuries:** "Who's on the Chiefs' active roster?" · "Any Bills players hurt right now?"
- **Advanced analytics:** "What's the Bills' offensive EPA per play?" · "Which teams have the best red-zone efficiency?" · "Give me Mahomes's QB advanced stats — CPOE, EPA/play, passer rating."
- **Betting splits:** "What's the Chiefs' ATS record as favorites?" · "What's their over/under record for the season?" · "How do they perform in primetime games?"
- **Weather:** "What's the weather forecast for the Bills game on Sunday?"

## Where the data comes from

- **ESPN public API** — teams, scoreboard, standings, schedules, rosters, injuries, news
- **nflverse** — per-season parquet artifacts: play-by-play EPA/CPOE/success, lines/totals/results
- **Open-Meteo** — free forecast + archive weather at stadium lat/lon
- **The Odds API** (optional, free tier) — live sportsbook lines for one tool

nflverse parquets are cached on disk — past seasons never re-download; the current season refreshes every 24 hours.

## Status

22 tools wired and working. Self-host via `uv`, or run from the Docker image.

## What you'll need

- Python 3.13+
- An Odds API key only if you want live sportsbook lines; everything else runs without one.

## Where to get it

[github.com/jedi-knights/jk-mcp-nfl](https://github.com/jedi-knights/jk-mcp-nfl)
