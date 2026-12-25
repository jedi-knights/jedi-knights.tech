---
title: "Tools"
description: "A plain-English tour of the tools we've built for building and running software — static analyzers, HTTP gateways, job schedulers, protocol auditors, test-run analyzers, requirements DSLs, and more."
date: 2026-12-25
---

## What this section is about

This part of the site covers the **tools** we've built for building and running software — things you install, run from a terminal, or wire into CI. Each one came out of a real problem we hit while building something else, and ended up small enough to publish on its own. Everything here lives on [GitHub](https://github.com/jedi-knights) — most of it MIT-licensed (wireaudit and test-insights are source-visible but not yet openly licensed); individual repos list their license.

If you're looking for frameworks or libraries meant to live inside another program, the Neovim section covers the editor side, the Sports section covers the sports-data SDKs, and the Identity section covers the auth platform. Everything in here is a **tool**: it runs on its own.

## A quick vocabulary for newcomers

- **CLI** — a program you run from a terminal by typing its name. `git`, `curl`, and `ls` are CLIs.
- **Static analyzer** — a tool that reads your source code (without running it) and reports issues the compiler won't catch: dead code, complexity, missing error handling, unsafe patterns.
- **Reverse proxy** — a server that sits in front of other servers and decides which requests go where. Adds rate limiting, authentication, retries, and observability without changing the services behind it.
- **Gateway** — an HTTP server that routes requests to multiple backend services. Conceptually the same as a reverse proxy; the word usually implies more decisioning (auth, policy, aggregation) and less pure forwarding.
- **Job scheduler** — a long-running program that triggers other programs on a schedule. `cron` is the classic example.
- **SARIF** — Static Analysis Results Interchange Format. The JSON shape GitHub expects when a tool wants its findings to appear in a repo's Security tab.
- **DSL** — Domain-Specific Language. A small, intentional language for one job. Gherkin is a DSL for behavior-driven tests; SQL is a DSL for relational queries.
- **Assembly** — the human-readable form of machine code. If you ever want to know *exactly* what the CPU is going to do, you read the assembly.

## What's in this section

### Code quality and analysis

- [**kyber**](kyber/) — function-level Go code-quality analyzer. Cyclomatic complexity, testability, readability, and more — for use inside CI, in a pre-commit hook, or as a quiet nudge in the editor. Complements golangci-lint by scoring the **shape** of code rather than its syntax.
- [**nasm-lint**](nasm-lint/) — static code analysis for NASM assembly. Ships as a CLI for local checks, an LSP for editor integration, and a GitHub Action that emits SARIF for the Security tab. Niche by construction — for the people writing enough assembly that "niche" is where they live.
- [**vcl-toolkit**](vcl-toolkit/) — static analysis and a test harness for VCL (Varnish Configuration Language). The Fastly / Varnish community has deep expertise and surprisingly few open tools; this closes some of that gap.

### Services and gateways

- [**api-gateway**](api-gateway/) — configurable Go reverse-proxy gateway. Rate limiting, circuit breaking, MCP routing, and pluggable middleware — sized to sit in front of a small constellation of services without turning the ops story into a research project.
- [**astromech**](astromech/) — Linux-cron-compatible job scheduler for Go. Library + daemon. OpenTelemetry out of the box, YAML config, per-job overlap policy. Cron, with real observability.

### Protocol + API auditing

- [**wireaudit**](wireaudit/) — standalone CLI that probes a live HTTP / HTTPS API and reports RFC 9110 / 9111 / 9112 protocol-conformance findings. The quiet class of problems unit tests never catch because they only show up on the wire.

### CI and test analytics

- [**test-insights**](test-insights/) — a Go + HTMX web application for analyzing test suite runs. Flaky tests, slowest cases, failure trends across CI pipelines. Stops the "pass? fail? fail again?" blur from drowning out the trend.
- [**allure-rs**](allure-rs/) — a blazing-fast, modular Rust alternative to Allure 2. Same report shape, no JVM.

### Requirements and docs

- [**lexicon**](lexicon/) — a markdown-native requirements DSL, translatable to Gherkin, Gauge, and beyond. Designed to keep Dev, QA, and Product reading the same requirement the same way.

### Repo + scaffolding utilities

- [**scaffit**](scaffit/) — a Go utility to consistently scaffold Go projects. Hexagonal layout, CI workflows, lint config, release automation — all wired up on day one.
- [**repometa**](repometa/) — a bounded Go library that scans a source repository and reports its components (buildable units) and monorepo workspace layout. Shared dependency for downstream tools.
- [**repo**](repo/) — demo CLI over `repometa`. Hexagonal Go with cobra + viper. The reference consumer of the library above.

## Where this is going

This section will grow as more of the small utilities that came out of real work get polished enough to publish. Expect additions in: database migration tooling, more static analyzers for languages that are under-served, and smaller CLIs we build-and-share rather than build-and-forget.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
