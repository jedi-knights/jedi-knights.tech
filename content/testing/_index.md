---
title: "Testing"
description: "The chain from a written requirement to a readable test report: a markdown-native requirements DSL, a JVM-free Allure report generator, and a web app for finding flaky tests and failure trends across CI runs."
date: 2026-12-31
---

## What this section is about

This part of the site covers the tools that sit along the path from **a requirement someone wrote down** to **a report someone actually reads**. Three tools, three stages:

1. [**lexicon**](lexicon/) — write the requirement once, in markdown, and generate the test scaffolding from it.
2. [**allure-rs**](allure-rs/) — turn a finished test run into a report, without shipping a Java runtime to do it.
3. [**test-insights**](test-insights/) — look across *many* runs and find the flaky tests, the slow tests, and the trend.

The through-line is that a test suite's value collapses when nobody trusts or reads its output. A requirement that Dev, QA, and Product each read differently produces tests that pass while the feature is wrong. A test that fails one run in nine trains everyone to re-run the pipeline instead of reading it. These tools attack both failure modes.

Everything here lives on [GitHub](https://github.com/jedi-knights), all MIT-licensed.

## A quick vocabulary for newcomers

- **DSL** — Domain-Specific Language. A small, intentional language for one job. SQL is a DSL for relational queries; Gherkin is a DSL for behavior-driven tests.
- **BDD** — Behavior-Driven Development. Writing the expected behavior in near-plain language first, then wiring each phrase to code. The point is that a non-engineer can read the spec.
- **Gherkin** — the `Given / When / Then` syntax used by Cucumber and friends. The most widely adopted BDD DSL.
- **Gauge** — another BDD runner, markdown-based instead of `Given/When/Then`-based.
- **Flaky test** — a test that passes and fails on the same code. The most expensive kind of test, because it costs trust in every *other* test alongside it.
- **Allure** — a widely used test-report format and viewer. Rich, readable output; historically a JVM dependency for teams that otherwise have none.
- **JVM** — Java Virtual Machine. Required to run Java programs, and a heavy thing to add to a Rust, Go, or Python project just to render a report.

## What's in this section

### Requirements

- [**lexicon**](lexicon/) — a markdown-native requirements DSL, translatable to Gherkin, Gauge, and beyond. Designed to keep Dev, QA, and Product reading the same requirement the same way, so the test suite is testing the thing that was actually asked for.

### Reporting

- [**allure-rs**](allure-rs/) — a fast, modular Rust alternative to Allure 2. Same report shape, no JVM. For teams that like Allure's output but don't want a Java runtime in their toolchain.

### Analytics across runs

- [**test-insights**](test-insights/) — a Go + HTMX web application for analyzing test-suite runs. Flaky tests, slowest cases, and failure trends across CI pipelines. Stops the "pass? fail? fail again?" blur from drowning out the trend.

## How this relates to the rest

Testing answers "did it behave correctly when we ran it?" The complementary question — "is it correct as written, before we run anything?" — belongs to [Analysis](/analysis/). The CI machinery that *invokes* these tools on every commit, including the test-result publisher that feeds reports back to a pull request, is in [Workflows](/workflows/). And [neospec](/neovim/neospec/) covers the editor-side of running specs while you write them.

## Where this is going

The gap worth closing is between stages two and three: a report generator and a trend analyzer that share one storage format, so adopting both doesn't mean parsing your results twice.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
