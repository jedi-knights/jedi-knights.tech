---
title: "kyber — function-level Go code-quality analyzer"
description: "Scores complexity, testability, and readability per function — for use inside CI, in a pre-commit hook, or as a quiet nudge in the editor. Complements golangci-lint by targeting the shape of code rather than its syntax."
date: 2026-12-25
tags: ["go", "static-analysis", "code-quality", "ci"]
weight: 50
aliases:
  - /en/projects/kyber/
---

## What it is

**kyber** is a function-level static analyzer for Go. It reads every function in a repo and scores it on cyclomatic complexity, testability, readability, and more — without running the code.

golangci-lint and friends are good at "did you forget this `error` check?" kyber is good at "this function is six if-branches deep, nobody can test it without mocking three services, and the name doesn't tell you what it does." Different class of finding, different signal.

## Who it's for

Teams who want to track the **shape** of their Go codebase the way they track the syntax — as a CI-gated metric that moves over time, not a one-off audit someone forgets about in a quarter.

## What's shipped today

- **Per-function metrics:** cyclomatic complexity, nesting depth, parameter and return count, name shape (length, verb-presence, package-suffix clash), approximate testability (dependency-reach score), and more as the set expands.
- **Thresholds and gates.** Configurable per-metric limits that fail CI when crossed — either as a hard stop or as a trending score that must not regress.
- **Report shapes:** console summary for humans, JSON for pipelines, GitHub PR annotations.
- **Pre-commit hook.** Scores only the functions touched by the staged diff so local checks stay fast.
- **Editor nudge.** LSP-adjacent surface that highlights functions above the threshold with inline diagnostics.

## Status

Active. Used in CI on several internal repos as the complexity canary.

## What you'll need

- **Go 1.23+** to build from source; the binary ships for every major platform.

## Where to get it

[github.com/jedi-knights/kyber](https://github.com/jedi-knights/kyber)
