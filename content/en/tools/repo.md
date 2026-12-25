---
title: "repo — demo CLI over the repometa library"
description: "Hexagonal Go with cobra + viper. The reference consumer of the repometa library — pointed at any repo, prints its components, workspaces, and monorepo layout."
date: 2026-12-25
tags: ["go", "cli", "cobra", "viper", "monorepo"]
weight: 160
---

## What it is

**repo** is a demo CLI over the [`repometa`](repometa/) library. Hexagonal Go with cobra + viper. Pointed at any repo, it prints the components (buildable units) and the monorepo workspace layout `repometa` can find there.

Primary purpose: **reference consumer** of the library — a worked example of how to adopt `repometa` cleanly in a cobra CLI, with hexagonal boundaries between the library and the CLI shell.

## Who it's for

Two audiences:

- **Go developers** who want a worked example of consuming `repometa` in their own CLI.
- **Anyone** who wants a quick "what's in this repo" answer without writing code.

## What's shipped today

- **`repo scan`** — scan the current directory; print components, workspaces, and layout.
- **`repo scan --json`** — same, in JSON for pipelines.
- **`repo components --json`** — components only.
- **`--config` + env-var overrides** — viper-backed, so the CLI matches every other cobra tool.

## Status

Active. Tracks the `repometa` library as it changes.

## What you'll need

- **Go 1.23+** to build.

## Where to get it

[github.com/jedi-knights/repo](https://github.com/jedi-knights/repo)
