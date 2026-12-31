---
title: "test-insights"
description: "A Go + HTMX web application for finding flaky tests, slowest cases, and failure trends across your CI pipelines. Stops the 'pass? fail? fail again?' blur from drowning out the trend."
date: 2026-12-25
tags: ["testing", "ci", "go", "htmx", "flaky-tests"]
weight: 110
aliases:
  - /tools/test-insights/
---

## What it is

**test-insights** is a Go + HTMX web application for analyzing test-suite runs. Point it at your CI's test-result output (JUnit XML, or others as adapters land), and it answers the questions your CI dashboard doesn't:

- Which tests are **flaky** — passing and failing on identical code, without a clear reason?
- Which tests are the **slowest** — and which have gotten slower over the last N weeks?
- Which failures **trend** across runs — a one-off vs. a regression vs. a slowly-degrading fixture?

## Who it's for

Teams whose CI has grown faster than their ability to read it. If you have hundreds or thousands of test cases and your current signal is "did the build go green?", this is for you.

## What's shipped today

- **JUnit XML ingest** — upload after each run; API endpoint for CI to POST to directly.
- **Flaky detection** — a test is flaky when its pass / fail ratio over the last N runs exceeds a configurable threshold **and** the surrounding commits don't explain the failures.
- **Slowness analysis** — p50 / p95 / p99 runtimes per test, per branch, over time. Alert on regressions.
- **Failure trend analysis** — grouping by error-message fingerprint so "database connection refused" shows up as one trend, not 400 separate failures.
- **HTMX front-end** — the whole UI is server-rendered with HTMX partials; no SPA build, no React, no CSS-in-JS. One Go binary.

## Status

Active.

## What you'll need

- **Go 1.23+** to build.
- **PostgreSQL** for storage.
- A CI pipeline that produces JUnit XML (most do).

## Where to get it

[github.com/jedi-knights/test-insights](https://github.com/jedi-knights/test-insights)
