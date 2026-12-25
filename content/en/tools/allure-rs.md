---
title: "allure-rs — a fast, modular Rust alternative to Allure 2"
description: "Same report shape, no JVM. For teams that love Allure's report format but don't love shipping a Java runtime alongside their Rust / Go / Python tests."
date: 2026-12-25
tags: ["rust", "testing", "reporting", "allure"]
weight: 120
---

## What it is

**allure-rs** is a blazing-fast, modular Rust alternative to [Allure 2](https://allurereport.org). Same report shape, same JSON intermediate format, same web dashboard layout — but written in Rust and shipped as a single binary.

Allure 2 is excellent at what it does. It's also a JVM application. If your test suite is Rust, Go, Python, or anything else that doesn't already need Java, adding a JVM to CI just for reporting is a tax. allure-rs removes that tax.

## Who it's for

Teams already using Allure or evaluating it for the report shape, who don't want the JVM runtime. Cross-language monorepos where "one reporter" across Rust / Go / Python tests is a nice-to-have.

## What's shipped today

- **Allure-compatible output** — reads the same JSON intermediate the Allure ecosystem has published for years, so existing framework adapters (Allure-pytest, Allure-junit5, etc.) emit output this tool can consume.
- **Modular architecture** — parser, renderer, and server are independent crates. Use the parser from your own code; use the renderer headlessly in CI to produce static HTML; or run the server for a live dashboard.
- **Single-binary distribution** — one release artifact per platform, no runtime dependencies.
- **Historic trends** — multi-run comparison, flaky-test detection, pass-rate trends.
- **Attachments** — screenshots, logs, and arbitrary files render in-line in the report.

## Status

Active. Rustacean emoji in the README — the maintainer takes crabs seriously.

## What you'll need

- Rust 1.75+ to build; binaries ship for every major platform.

## Where to get it

[github.com/jedi-knights/allure-rs](https://github.com/jedi-knights/allure-rs)
