---
title: "scaffit — scaffold Go projects consistently"
description: "A Go utility that creates a new Go project with a hexagonal layout, CI workflows, lint config, and release automation wired up from day one."
date: 2026-12-25
tags: ["go", "scaffolding", "cli", "template"]
weight: 140
---

## What it is

**scaffit** is a Go utility for scaffolding new Go projects. Point it at a directory, give it a project name, and get a project skeleton with:

- hexagonal `cmd/` + `internal/` + `pkg/` layout;
- a `Taskfile.yml` with `build` / `test` / `lint` / `run` entry points;
- golangci-lint configured against a pinned version;
- GitHub Actions workflows for CI and release;
- a `.goreleaser.yaml` for cross-platform release artifacts;
- README, LICENSE, CONTRIBUTING, and CHANGELOG starter files.

## Who it's for

Anyone starting a new Go project who wants the first-day setup done the same way every time. Especially useful across a portfolio of related projects where "consistency across repos" is a real value.

## What's shipped today

- **Templates** — library, CLI, web service, and microservice shapes.
- **Config** — a `scaffit.yaml` captures org name, author, license, Go version floor so the defaults aren't hardcoded.
- **Idempotent regeneration** — re-running scaffit over an existing project refreshes the files it owns without clobbering your code.

## Status

Active. Used internally as the canonical setup for every new jedi-knights Go repo.

## What you'll need

- **Go 1.23+** to build.

## Where to get it

[github.com/jedi-knights/scaffit](https://github.com/jedi-knights/scaffit)
