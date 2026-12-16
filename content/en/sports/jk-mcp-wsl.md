---
title: "jk-mcp-wsl — live Women's Super League data for Claude"
description: "An MCP server that gives Claude live Women's Super League (England) data: scores, standings, rosters, schedules, and schedule-strength analytics."
date: 2026-12-16
tags: ["mcp", "sports", "soccer", "wsl"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**jk-mcp-wsl** is an MCP server that plugs into Claude and gives it live access to the Women's Super League — the top flight of English women's football, 14 clubs, spun out of The FA in 2024 into its own fully-professional operating company.

Eleven read-only tools in the v1 surface.

## Who it's for

WSL fans and analysts who want live scores, standings, and schedule-strength context through Claude without a subscription.

## What you can ask

- **Live data:** "Show me the current WSL table." · "What were this weekend's WSL scores?" · "When does Arsenal Women play next?"
- **Teams and rosters:** "List all 14 WSL clubs." · "Who's on Chelsea Women's roster?"
- **Match detail:** "Who scored in the most recent Arsenal vs Chelsea WSL match?"
- **Schedule-strength analytics:** "What's Manchester City Women's opponent-adjusted PPG?" · "Split Aston Villa Women's record by opponent tier."

## Where the data comes from

The **ESPN public API** — the cleanest freely accessible source. Rich per-player and team-season stats, historically served via `api-sdp.wslfootball.com`, are deferred to v2 pending discovery of the correct request shape.

## Status

v1 released. ESPN surface is complete; SDP-tier stats, FA Cup, Continental Cup, and UEFA Women's Champions League fixtures are on the roadmap.

## What you'll need

- Python 3.13+ and [uv](https://docs.astral.sh/uv/) to self-host.

## Where to get it

[github.com/jedi-knights/jk-mcp-wsl](https://github.com/jedi-knights/jk-mcp-wsl)
