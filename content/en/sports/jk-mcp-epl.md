---
title: "jk-mcp-epl — live English Premier League data for Claude"
description: "An MCP server that gives Claude live Premier League data from ESPN plus richer Pulselive/Opta player registrations, with schedule-strength analytics."
date: 2026-12-16
tags: ["mcp", "sports", "soccer", "premier-league"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**jk-mcp-epl** is an MCP server that plugs into Claude and gives it live access to the English Premier League: all 20 clubs, match scores, standings, team schedules, rosters, match details, player registrations from the Opta-powered feed that powers premierleague.com, and derived schedule-strength analytics.

Twelve read-only tools in the v1 surface.

## Who it's for

Premier League fans and analysts who want today's table or last night's results through Claude, plus anyone who wants the richer per-player data — Opta IDs, positional detail ("Right Winger" rather than generic "M"), shirt numbers, nationality — that the ESPN feed alone doesn't expose.

## What you can ask

- **Live data:** "Show me the current Premier League table." · "What were yesterday's scores?" · "When does Arsenal play next?"
- **Teams and rosters:** "List all 20 Premier League clubs." · "Who's on Liverpool's roster?"
- **Match detail:** "Who scored in the most recent North London derby?"
- **Players (Opta):** "Give me Manchester City's full player registry with Opta IDs."
- **Schedule-strength analytics:** "What's Aston Villa's opponent-adjusted PPG?" · "Split Brentford's record across top / middle / bottom tier opponents."

## Where the data comes from

Two sources: **ESPN public API** for the normalized league feed, and **`footballapi.pulselive.com`** (used unauthenticated, requires an `Origin: https://www.premierleague.com` header) for Opta-cross-referenced player data.

## Status

v1 released. ESPN + Pulselive surfaces are live; cup competitions (FA Cup, Carabao Cup), per-half splits, and xG are on the roadmap.

## What you'll need

- Python 3.13+ and [uv](https://docs.astral.sh/uv/) to self-host.

## Where to get it

[github.com/jedi-knights/jk-mcp-epl](https://github.com/jedi-knights/jk-mcp-epl)
