---
title: "jk-mcp-ncaa-soccer — NCAA men's and women's soccer data for Claude"
description: "An MCP server that exposes NCAA men's and women's soccer scoreboards across Divisions I–III, with locally computed NCAA RPI breakdowns."
date: 2026-12-16
tags: ["mcp", "sports", "soccer", "ncaa"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**jk-mcp-ncaa-soccer** is an MCP server that plugs into Claude and gives it access to NCAA men's and women's soccer data — daily scoreboards across Division I, II, and III — plus a locally computed NCAA RPI breakdown (E1 / E2 / E3 and the composite) for any team in a season.

## Who it's for

College soccer fans, coaches, and parents tracking a prospect's team or conference — anyone who wants a clean way to pull NCAA scoreboard data and RPI context through Claude.

## What you can ask

- **Scoreboards:** "Show me today's D1 women's soccer scoreboard." · "What were the D2 men's scores on Saturday?"
- **RPI:** "Give me North Carolina's 2024 women's RPI with the full WP / OWP / OOWP breakdown." · "Who had the best RPI in the D1 men's field?"

## Where the data comes from

The public `data.ncaa.com` Casablanca feed for scoreboards. RPI is computed locally by walking a season-long scoreboard — the math is provided by the shared [jk-soccer-core](https://github.com/jedi-knights/jk-soccer-core) library.

## Status

Early scaffolding. Two tools today — `get_scoreboard` and `compute_rpi` — with more coming as the shared core grows.

## What you'll need

- Python 3.13+ and [uv](https://docs.astral.sh/uv/) to self-host.

## Where to get it

[github.com/jedi-knights/jk-mcp-ncaa-soccer](https://github.com/jedi-knights/jk-mcp-ncaa-soccer)
