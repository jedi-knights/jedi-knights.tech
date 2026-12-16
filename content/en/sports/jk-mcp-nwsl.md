---
title: "jk-mcp-nwsl — live NWSL data for Claude"
description: "An MCP server that gives Claude live NWSL data: scores, standings, rosters, player and team stats, historical seasons, and awards."
date: 2026-12-16
tags: ["mcp", "sports", "soccer", "nwsl"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**jk-mcp-nwsl** is an MCP server that plugs into Claude and gives it live access to the National Women's Soccer League — scores, standings, rosters, player and team stats, historical seasons back to 2016, Challenge Cup results, and award articles.

Once connected, you can ask Claude natural-language questions about the NWSL and get accurate, up-to-date answers.

## Who it's for

Fans, analysts, journalists, and anyone else who wants live NWSL information through Claude. No subscription, no API key, and no programming required to use it.

## What you can ask

- **Standings:** "Who is leading the NWSL standings right now?" · "Who won the 2018 regular season?"
- **Scores and results:** "What were the scores from this past weekend?" · "When does Bay FC play next?"
- **Match details:** "Who scored in the most recent Portland-Carolina match?" · "What was the attendance at Denver's home opener?"
- **Rosters:** "Who's on the Portland Thorns roster?" · "Which Angel City players are international?"
- **Player and team stats:** "Who's the top scorer in the NWSL right now?" · "Who leads the league in saves?"
- **Schedule-strength analytics:** "What's Washington's opponent-adjusted points-per-game?" · "Split Bay FC's record by opponent tier."
- **Awards:** "Who won the latest Player of the Month?"

## Where the data comes from

Three sources: the **ESPN public API** (teams, schedules, scores, standings, news), the unofficial **SDP/Opta feed** powering nwslsoccer.com (player stats, team aggregates, historical standings, Challenge Cup), and the **official NWSL CMS** (award articles). No auth required.

## How to use it

A public hosted instance runs on Fly.io through our [api-gateway](https://github.com/jedi-knights/api-gateway). No install required — point your MCP client at the URL below.

```
https://jk-api-gateway.fly.dev/mcp/nwsl
```

For Claude Code:

```sh
claude mcp add --transport http --scope user nwsl https://jk-api-gateway.fly.dev/mcp/nwsl
```

Full install instructions (Claude Desktop, Docker, self-hosted) are in the repo.

## Status

Actively maintained. 91.9% test coverage.

## Where to get it

[github.com/jedi-knights/jk-mcp-nwsl](https://github.com/jedi-knights/jk-mcp-nwsl)
