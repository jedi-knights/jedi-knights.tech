---
title: "jk-mcp-ecnl — live youth-soccer data for Claude"
description: "An MCP server that gives Claude live ECNL and ECRL data: schedules, standings, results, teams, clubs, and RPI ratings for every conference and age group."
date: 2026-12-16
tags: ["mcp", "sports", "youth-soccer", "ecnl"]
---

## What it is

**jk-mcp-ecnl** is an MCP server that plugs into Claude (or any MCP-compatible client) and gives it live access to **ECNL** (Elite Clubs National League) and **ECRL** (ECNL Regional League) data: schedules, standings, results, teams, clubs, and RPI ratings — for both boys and girls, across every conference and age group.

Once connected, you can ask Claude natural-language questions ("What's the schedule for the ECNL Girls Southeast U15 flight?" or "Rank the ECNL Girls Southwest U17 flight by RPI") and get accurate, up-to-date answers.

## Who it's for

Parents, players, coaches, and club staff who want to pull up live ECNL/ECRL information through Claude without wrestling with a spreadsheet or a league website. No subscription, no API key, no programming required.

This is the server that got the Sports section started — making youth-sports information easier for families to work with was the first problem we tried to solve, and it set the shape every sibling server has followed since.

## What you can ask

- **Standings:** "Show me the ECNL Girls Southwest U17 standings."
- **Schedules:** "When does Slammers FC HB Koge play next?"
- **Results:** "Give me Beach FC's results so far this season."
- **Clubs and teams:** "Which clubs are competing in the ECNL Girls Southwest event?"
- **RPI analysis:** "What's Slammers FC's RPI, broken down into WP, OWP, and OOWP?"
- **Playoffs:** "Is there a playoff bracket for the ECNL Girls Southwest U19 flight?"

Claude chains the tools for you — you never supply event IDs or flight IDs by hand.

## Where the data comes from

The public **Total Global Sports / AthleteOne API** that powers [theecnl.com](https://theecnl.com/). No auth required.

## How to use it

A public hosted instance runs behind our [api-gateway](https://github.com/jedi-knights/api-gateway) on Fly.io. No install, no Python, no cloning required — point your MCP client at the URL below and you're done.

```
https://jk-api-gateway.fly.dev/mcp/ecnl
```

For Claude Code:

```sh
claude mcp add --transport http --scope user ecnl https://jk-api-gateway.fly.dev/mcp/ecnl
```

Full install instructions (Claude Desktop, Docker, self-hosted) are in the repo.

## Status

Actively maintained. 92.7% test coverage.

## Where to get it

[github.com/jedi-knights/jk-mcp-ecnl](https://github.com/jedi-knights/jk-mcp-ecnl)
