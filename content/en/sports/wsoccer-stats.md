---
title: "wsoccer-stats — desktop viewer for NCAA women's soccer stats"
description: "A Tauri + React desktop app for NCAA Division I women's soccer standings, on-demand RPI rankings, and per-team drill-down. Fresh scaffold today; being folded into the cutline platform."
date: 2026-12-25
tags: ["ncaa", "sports", "soccer", "desktop", "tauri", "wip"]
---

## What it is

**wsoccer-stats** is a desktop viewer for NCAA Division I women's soccer statistics: standings, RPI rankings computed on demand, and per-team drill-down into schedule and opponents. Solo local-use tool, offline-capable once data is ingested.

## Status

**Fresh scaffold.** No data ingest, no RPI engine, and no UI wired up yet. The Tauri shell and the directory layout are in place, and the RPI methodology notes below are settled; the implementation work is what remains. Set expectations accordingly.

The surrounding effort is also consolidating — the roster, result, schedule, and RPI pipelines are being built into [**cutline**](cutline/)'s services + ingest worker. When that lands, wsoccer-stats either becomes a thin Tauri shell over the cutline gateway or is retired in favor of a web surface on top of the same data.

## Licensing

**Commercial, source-available, not open-sourced** — part of The Cutline platform. The repo is public to read but not licensed for reuse; if you want the data behind what wsoccer-stats will eventually display, consume it through [`cutline-go-sdk`](cutline-go-sdk/) against the live [thecutline.app](https://thecutline.app) service.

## Stack

- **Tauri v2** (Rust backend, WebView frontend)
- **React + TypeScript + Vite**
- **Data source: TBD** — the sibling `athletics-ingest-platform` handled roster ingest; result / schedule / RPI ingest is the piece that is not yet built here and lives in cutline going forward.

## RPI methodology (settled)

The RPI column, once implemented, follows the NCAA Division I women's soccer formula. The specific weights below were **reverse-engineered from NCAA's published RPI table** — a grid search over location bias and component weights produced **12/25 exact rank matches and 24/25 within 5 ranks** on an Oct 13 snapshot, versus 4/25 and 20/25 for the commonly-cited 0.25 / 0.50 / 0.25 + ×0.6 / ×1.4 numbers (which are the pre-2005 men's basketball spec):

```
RPI = 0.25 · AWP + 0.55 · OWP + 0.20 · OOWP + Σ Δ_g
```

- **AWP** — Adjusted Winning Percentage. Each result is weighted by game location before summing:

  | Result | Home | Away | Neutral |
  |---|---|---|---|
  | Win | ×0.8 | ×1.2 | ×1.0 |
  | Loss | ×1.2 | ×0.8 | ×1.0 |
  | Tie | half-win + half-loss, each at the location's weight |

  A road win counts as 1.2 wins; a home loss counts as 1.2 losses; a home tie counts as 0.4 wins + 0.6 losses. The adjusted record is `AWP = adj_W / (adj_W + adj_L)`.

- **OWP** — mean plain winning percentage of each D1 opponent, with games against the team itself removed. The Strength-of-Schedule component.
- **OOWP** — mean plain OWP of each D1 opponent's own opponents.
- **Σ Δ_g** — the "good-win / bad-loss" bonus terms the NCAA table shows a small positive contribution from; the exact formula isn't published, so the grid search settled on a conservative approximation.

## What you'll need

Nothing to install today — there's nothing to run yet. For development (Tauri contributors):

- **Rust**, **Node (LTS)**, **Xcode Command Line Tools** on macOS.

## Where to get it

[github.com/jedi-knights/wsoccer-stats](https://github.com/jedi-knights/wsoccer-stats)
