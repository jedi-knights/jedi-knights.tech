---
title: "repometa — scan a repo, report its components"
description: "A bounded Go library that scans a source repository and reports its components (buildable units) and monorepo workspace layout. Shared dependency for downstream tools."
date: 2026-12-25
tags: ["go", "library", "repo-analysis", "monorepo"]
weight: 150
---

## What it is

**repometa** is a bounded Go library that scans a source repository and reports:

- its **components** — the buildable units it contains (`cmd/*`, modules, packages, workspaces);
- its **monorepo workspace layout** — how those components relate (Go workspace members, Taskfile include graph, build-system boundaries).

It is a **library**, not a CLI. It's intended to be the shared dependency for downstream tools that want this information without reimplementing the scan each time. The [`repo`](repo/) CLI next door is the demo consumer.

## Who it's for

Go tool authors who need "what's in this repo and how is it organized" answered reliably. Specifically: CI dashboards, release-automation tools, polyrepo-to-monorepo migrators, documentation generators.

## What's shipped today

- **Component discovery** — recognizes `cmd/`, module roots, workspace members, and nested Go projects.
- **Dependency scan** — go.mod / go.work parsing; local replace-directive awareness.
- **Monorepo awareness** — Taskfile include graphs, build-system boundaries, per-component configuration.
- **Bounded** — explicit size + depth caps so running it on a pathological tree can't hang your tool.

## Status

Active. Used by the `repo` CLI and by internal tooling.

## What you'll need

- **Go 1.23+** as a library dependency.

## Where to get it

[github.com/jedi-knights/repometa](https://github.com/jedi-knights/repometa)
