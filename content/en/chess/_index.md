---
title: "Chess"
description: "A C++ chess engine with bitboard move generation and a Tauri + Three.js desktop app that visualizes games move by move. The engine does the chess; the app lets you watch it."
date: 2026-12-25
---

## What this section is about

This part of the site covers the chess work: a **chess engine** written in C++ that speaks the UCI protocol other front-ends use, and a **desktop viewer app** that reads games and steps through them with a 3D board. Everything here lives on [GitHub](https://github.com/jedi-knights) — most of it MIT-licensed; individual repos list their license.

Two small projects, written together so each exercises the other.

## A quick vocabulary for newcomers

- **Chess engine** — a program that plays chess. Given a position, it picks a move. The best modern engines are deep neural networks (Leela, Stockfish NNUE); classical engines like this one search the game tree with hand-written evaluations.
- **Bitboard** — a 64-bit integer where each bit represents one square of the board. Modern engines use several bitboards (one per piece type, per color) because a single 64-bit `AND` can answer questions like "which pawns can defend this knight?" that otherwise need a loop.
- **UCI (Universal Chess Interface)** — the text protocol most engines and most chess GUIs agree on. `position`, `go`, `bestmove` — a handful of commands, no proprietary wrapper. If an engine speaks UCI, it works with every UCI-aware front-end (ChessBase, Arena, cutechess-cli, SCID, ours).
- **PGN (Portable Game Notation)** — the plain-text format one game of chess is recorded in. One file, one game, every move with annotation if the player felt moved.

## What's in this section

- [**chess-engine**](chess-engine/) — the engine. C++, bitboard move generation, UCI-compliant. Pair it with any UCI front-end; it is also the one chess-board uses in its analyze mode.
- [**chess-board**](chess-board/) — the viewer. Tauri + Three.js desktop app that loads a PGN and lets you step through the game move by move with a 3D board.

## Where this is going

The engine is the deeper project and the one that will grow most. Expect: NNUE-style evaluation experiments, opening-book integration, Syzygy endgame tablebase support, and benchmarking against the UCI testing suites. The viewer stays small — its job is "watch a game in a nice window," not compete with ChessBase.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
