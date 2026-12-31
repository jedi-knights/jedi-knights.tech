---
title: "Work"

description: "A tech collective that builds in the open. Developer tools, platforms, plugins, writing. Most of it MIT-licensed on GitHub; some pieces are commercial."
theme_version: '2.8.2'
# Twelve destinations: the list runs in two columns on wide viewports
# rather than one long scroll. See .jk-section-index--nav in jk.css.
nav_columns: true
---

Welcome. We're a tech collective that builds in the open. Developer tools, platforms, plugins, writing — on [GitHub](https://github.com/jedi-knights). Most repos are MIT-licensed; some are commercial — [The Cutline](/sports/cutline/) sports-data platform and [Aurora](/aurora/) are source-available but not open-sourced, and each has its own pricing. Each repo's license (or absence of one) is the source of truth.

A few places to start, depending on why you're here:

- **[Neovim](/neovim/)** — a full Neovim distribution ([yoda.nvim](/neovim/yoda-nvim/)), ten plugins, and the tools we use to build and test them ([plug-audit](/neovim/plug-audit/), [plug-scaffold](/neovim/plug-scaffold/), [neospec](/neovim/neospec/)).
- **[Sports](/sports/)** — MCP servers that give Claude live sports data: NWSL, Premier League, MLS, NFL, USL Super League, WSL, plus ECNL and ECRL youth soccer. The NCAA stack (college-sports-api, cutline, cutline-go-sdk) sits alongside.
- **[Holocron](/holocron/)** — a Go-native message broker with Python, TypeScript, and .NET SDKs plus a live-updating dashboard.
- **[Identity](/identity/)** — [identity-platform-go](/identity/identity-platform-go/), a reference OAuth 2.0 / OIDC platform in Go (eight small services), plus [jk-metering](/identity/jk-metering/), the Lago billing shim that pairs with it.
- **[Locus](/locus/)** — location-services monorepo: [places](/locus/places/) (OSM POI search), [geocoder](/locus/geocoder/) (Nominatim + offline Census ZCTA), [tz](/locus/tz/) (offline IANA zone lookup), plus reserved slots for routing / matrix / isochrone. First consumer is Kickabout's park picker.
- **[Tools](/tools/)** — static analyzers ([kyber](/tools/kyber/), [nasm-lint](/tools/nasm-lint/), [vcl-toolkit](/tools/vcl-toolkit/)), services ([api-gateway](/tools/api-gateway/), [astromech](/tools/astromech/)), protocol auditing ([wireaudit](/tools/wireaudit/)), test analytics ([test-insights](/tools/test-insights/), [allure-rs](/tools/allure-rs/)), and scaffolding ([scaffit](/tools/scaffit/), [repometa](/tools/repometa/) + [repo](/tools/repo/)).
- **[Chess](/chess/)** — a C++ [chess-engine](/chess/chess-engine/) with bitboard move generation and UCI support, plus [chess-board](/chess/chess-board/), a Tauri + Three.js desktop viewer.
- **[TOON](/toon/)** — Token-Oriented Object Notation (spec v4.1): Go, Python, and Rust implementations with wire-compatible semantics across all three, plus a TOON ⇄ JSON / YAML converter CLI.
- **[Workflows](/workflows/)** — the CI-pipeline utilities underneath the rest of the portfolio: semantic-release implementations (Go, Python × 2), commitlint, coverage-badge, publish-test-results, uv-publish, uv-python-setup.
- **[Apps](/apps/)** — consumer apps built on the platform. [Kickabout](/apps/kickabout/) is a pickup-soccer scheduler that puts the share link in your group text and skips accounts for the players — propose a few times, everyone taps in, lock in the winner.
- **[Aurora](/aurora/)** — a unified personal-productivity app. One place for thinking, journaling, and planning; three modes, one underlying store. In development.
- **[Articles](/post/)** — short pieces and a book-in-progress; the first chapters are up.

If you want the origin story — how youth-sports frustrations turned into an open-source hub across many domains — the [About page](/about/) tells that.
