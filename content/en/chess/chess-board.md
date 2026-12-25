---
title: "chess-board — a Tauri + Three.js chess game viewer"
description: "Desktop app for visualizing and stepping through chess games move by move. Load a PGN, step through with arrow keys, rotate the board. The companion to chess-engine."
date: 2026-12-25
tags: ["chess", "tauri", "threejs", "desktop", "pgn"]
---

## What it is

**chess-board** is a desktop app that loads a PGN file and lets you step through the game move by move. Tauri v2 shell, Three.js 3D board, and a controls panel on the side for the usual game controls (back / forward / jump to move / flip board).

Written as the companion to [chess-engine](chess-engine/) — the engine plays, the board watches.

## Who it's for

Anyone reading a chess game and wanting a pleasant desktop surface for it. Study your own games, your opponent's games, the latest Candidates, a classical collection of Capablanca endgames.

## What's shipped today

- **PGN loader** — drag-and-drop or File → Open. Multi-game PGN files with a game picker.
- **3D board** — Three.js scene, standard pieces, soft shadows, two-finger rotate on trackpad, scroll-to-zoom.
- **Move controls** — keyboard arrows for step forward / back; number keys jump to the Nth move; `F` flips the board.
- **Annotation display** — PGN comments and NAGs (`!`, `?`, `??`, `!!`, `!?`, `?!`) rendered next to the move list.
- **Engine analyze mode** — point at a local UCI engine (chess-engine or any other) and get live evaluation as you step through.

## Status

Active. Primary target is macOS; Linux works; Windows exists but the pipeline tests it least often.

## What you'll need

- **Rust toolchain** (for the Tauri backend).
- **Node.js LTS** (for the frontend build).
- Tauri's per-OS prerequisites — Xcode Command Line Tools on macOS, WebKit2GTK on Linux, WebView2 Runtime on Windows.
- Optional: a UCI engine on `$PATH` for analyze mode.

## Where to get it

[github.com/jedi-knights/chess-board](https://github.com/jedi-knights/chess-board)
