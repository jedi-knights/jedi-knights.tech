---
title: "jk-mcp-mls — live Major League Soccer data for Claude"
description: "An MCP server that gives Claude live MLS data: scores, standings, rosters, schedules, and schedule-strength analytics across Eastern and Western Conferences."
date: 2026-12-16
tags: ["mcp", "sports", "soccer", "mls"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**jk-mcp-mls** is an MCP server that plugs into Claude and gives it live access to Major League Soccer: all 30 clubs, match scores, standings grouped by Eastern and Western Conferences, team schedules, rosters, match details, and derived schedule-strength analytics.

Eleven read-only tools in the v1 surface.

## Who it's for

MLS fans who want to pull up today's standings or last night's scores through Claude, and analysts who want quick schedule-strength context ("who's played the hardest schedule?") that the raw league table doesn't expose.

## What you can ask

- **Live data:** "Show me the current MLS standings." · "What were last night's scores?" · "When does LAFC play next?"
- **Teams and rosters:** "List all the MLS clubs." · "Who's on the Inter Miami roster?"
- **Match detail:** "Who scored in the most recent LA Galaxy vs LAFC match?"
- **Schedule-strength analytics:** "What's Seattle's opponent-adjusted PPG?" · "Split Columbus's record across top / middle / bottom tier opponents."

## Where the data comes from

The **ESPN public API** — the cleanest freely accessible source for MLS. Richer sources (mlssoccer.com's Opta-powered feed, league award articles, Leagues Cup, U.S. Open Cup, Concacaf Champions Cup) are on the roadmap.

## Status

v1 released. ESPN surface is complete; cross-competition tools and richer stats are deferred to v2.

## What you'll need

- Python 3.13+ and [uv](https://docs.astral.sh/uv/) to self-host.

## Where to get it

[github.com/jedi-knights/jk-mcp-mls](https://github.com/jedi-knights/jk-mcp-mls)
