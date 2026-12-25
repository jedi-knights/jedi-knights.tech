---
title: "chess-engine — a C++ chess engine with bitboards + UCI"
description: "Classical chess engine in C++. Bitboard move generation, alpha-beta search, UCI protocol — slot it into any UCI-aware front-end."
date: 2026-12-25
tags: ["chess", "cpp", "engine", "uci", "bitboard"]
---

## What it is

**chess-engine** is a classical chess engine written in C++. Bitboard move generation, alpha-beta search with transposition tables, hand-written static evaluation, UCI protocol support. Slot it into any UCI-aware front-end (ChessBase, Arena, cutechess-cli, chess-board, your own) and it plays.

## Who it's for

Two audiences:

- **Chess programmers** who want a readable, from-scratch engine to study or extend. The C++ is modern (C++20) without being clever; the bitboard code is commented; the search is step-through-able with a debugger.
- **Chess front-end authors** who need a local UCI engine for sparring, testing, or offline analysis.

## What's shipped today

- **Bitboard-based move generation** — one 64-bit integer per piece-type-per-color, standard magic bitboards for sliding pieces (rook, bishop, queen), pre-computed attack tables.
- **Alpha-beta search** — negamax with alpha-beta pruning, iterative deepening, quiescence search, transposition table, principal-variation move ordering.
- **Static evaluation** — material + piece-square tables + mobility + king safety. Tuned by self-play.
- **UCI protocol** — `uci`, `isready`, `position`, `go`, `stop`, `quit` fully implemented. `info` output during search so front-ends can show depth, score, PV, nodes/sec.
- **Opening book** — small built-in book; override via UCI option.

## Status

Active. Rated in the "amateur-strong-club-player" range at this stage; strength grows with every evaluation tuning pass.

## What you'll need

- A **C++20** compiler (GCC 11+, Clang 14+, MSVC 17.4+).
- **CMake 3.20+**.
- A **UCI front-end** to play against it — [chess-board](chess-board/) is the sibling viewer here; [cutechess-cli](https://github.com/cutechess/cutechess) is the standard testing harness.

## Where to get it

[github.com/jedi-knights/chess-engine](https://github.com/jedi-knights/chess-engine)
