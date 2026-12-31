---
title: "Work"

description: "A tech collective that builds in the open. Developer tools, platforms, plugins, writing. Most of it MIT-licensed on GitHub; some pieces are commercial."
theme_version: '2.8.2'
# Four coherent groups, each one element via the `group` shortcode so
# they can flow in two balanced columns on wide viewports without a
# group being cut across the column break. See
# .jk-section-index--groups in jk.css.
nav_groups: true
aliases:
  # /tools/ was retired on 2026-12-31 when its six unrelated families
  # were split into Analysis, Testing, Scaffolding, and Services. The
  # old section index has no single successor, so it lands here on the
  # directory that lists all four. Individual tool pages keep working
  # via their own per-page aliases.
  - /tools/
---

We're a tech collective that builds in the open — on [GitHub](https://github.com/jedi-knights). Most repos are MIT-licensed; [The Cutline](/sports/cutline/) and [Aurora](/aurora/) are source-available but not open-sourced, and each has its own pricing. Each repo's license (or absence of one) is the source of truth.

This page is the directory. Each section below describes its own work in full.

{{< group title="Developer tools" >}}
Install and run while building software — in your editor, from a terminal, or inside CI.

- **[Neovim](/neovim/)** — a full distribution ([yoda.nvim](/neovim/yoda-nvim/)), ten plugins, and the tooling we build them with.
- **[Analysis](/analysis/)** — analyzers that read your code or your traffic and report what's wrong. Go, assembly, Varnish, and live-API conformance.
- **[Testing](/testing/)** — the chain from a written requirement to a report someone actually reads.
- **[Scaffolding](/scaffolding/)** — tools for the shape of a repository: one writes a new one, two read an existing one.
- **[Workflows](/workflows/)** — the CI-pipeline utilities underneath everything else: release automation, commit linting, coverage badges, test-result publishing.
{{< /group >}}

{{< group title="Platforms and infrastructure" >}}
Long-running systems you deploy and operate, rather than commands you invoke.

- **[Identity](/identity/)** — a reference OAuth 2.0 / OIDC platform in Go, plus the metering plane that bills against it.
- **[Services](/services/)** — the generic runtime pieces: an HTTP gateway and a cron-compatible scheduler, both with observability built in.
- **[Holocron](/holocron/)** — a Go-native message broker with Python, TypeScript, and .NET SDKs plus a live dashboard.
{{< /group >}}

{{< group title="Data, APIs, and formats" >}}
Sources of structured data, and the wire formats that carry it.

- **[Sports](/sports/)** — MCP servers that give Claude live sports data: eight leagues, plus ECNL and ECRL youth soccer and the NCAA stack behind [The Cutline](/sports/cutline/).
- **[Locus](/locus/)** — location services: POI search, geocoding, and offline timezone lookup. First consumer is Kickabout's park picker.
- **[TOON](/toon/)** — Token-Oriented Object Notation, implemented in Go, Python, and Rust with identical wire bytes across all three.
{{< /group >}}

{{< group title="Applications" >}}
Things with a user interface, built on top of everything above.

- **[Apps](/apps/)** — [Kickabout](/apps/kickabout/) is a pickup-soccer scheduler: propose a few times, everyone taps in from the group text, lock in the winner. No accounts for players.
- **[Aurora](/aurora/)** — a unified personal-productivity app. Thinking, journaling, and planning in three modes over one store. In development.
- **[Chess](/chess/)** — a C++ engine with bitboard move generation and UCI support, plus a Tauri + Three.js desktop viewer.
{{< /group >}}

If you want the origin story — how youth-sports frustrations turned into an open-source hub across many domains — the [About page](/about/) tells that.
