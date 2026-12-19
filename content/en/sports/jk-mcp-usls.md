---
title: "jk-mcp-usls — live USL Super League data for Claude"
description: "An MCP server that gives Claude live USL Super League data: scores, standings, rosters, schedules, and schedule-strength analytics."
date: 2026-12-16
tags: ["mcp", "sports", "soccer", "usls"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**jk-mcp-usls** is an MCP server that plugs into Claude and gives it live access to the **USL Super League** — the U.S. women's league that kicked off in 2024, eight clubs in the v1 season.

Eleven read-only tools in the v1 surface.

## Who it's for

Fans and analysts following the new U.S. women's pro league who want live scores, standings, and schedule-strength context through Claude.

## What you can ask

- **Live data:** "Show me the current USL Super League table." · "What were this weekend's scores?" · "When does Fort Lauderdale United FC play next?"
- **Teams and rosters:** "List the USL Super League clubs." · "Who's on Carolina Ascent FC's roster?"
- **Match detail:** "Who scored in the most recent Tampa Bay Sun FC match?"
- **Schedule-strength analytics:** "What's Dallas Trinity's opponent-adjusted PPG?" · "Split Spokane Zephyr's record by opponent tier."

## Where the data comes from

The **ESPN public API** — the only clean JSON source, because the league's own site (`gainbridgesuperleague.com`) exposes match data only through a licensed Opta widget embed.

## Status

v1 released. ESPN surface is complete; richer player/team stats are on the roadmap if a stable second-tier feed becomes available.

## What you'll need

- Python 3.13+ and [uv](https://docs.astral.sh/uv/) to self-host.

## Where to get it

[github.com/jedi-knights/jk-mcp-usls](https://github.com/jedi-knights/jk-mcp-usls)
