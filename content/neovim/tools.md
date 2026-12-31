---
title: "Neovim tooling"
description: "Three programs that run outside the editor: a static analyzer for plugin repos, a plugin generator, and a Go test runner that downloads a pinned Neovim and produces coverage reports."
date: 2026-12-31
tags: ["neovim", "tooling", "ci"]
# Excluded from the /neovim/ paginated card grid in layouts/_default/list.html.
# That grid lists projects; this page is a hub pointing at them, and a card for
# it would sit alongside the very pages it links to.
_build:
  list: never
  render: always
---

## What this page is

These three don't run inside Neovim. They run in a terminal or in CI, and what they operate *on* is a plugin repository. They're the tools we build the [plugins](/neovim/plugins/) with. Everything here lives on [GitHub](https://github.com/jedi-knights), all MIT-licensed.

The split matters because it changes who they're for: a plugin is for anyone editing code, while these are for anyone **maintaining a plugin**.

## Authoring

- [**plug-scaffold**](/neovim/plug-scaffold/) — a project generator that creates a new plugin skeleton, ready to build and release on the first commit.
- [**plug-audit**](/neovim/plug-audit/) — a static analyzer that checks a Neovim plugin repo against the quiet conventions every long-lived plugin ends up following. Pairs with `plug-scaffold`: scaffolds are clean out of the box.

## Testing and CI

- [**neospec**](/neovim/neospec/) — one Go binary that runs Lua tests for Neovim plugins and distributions in CI, with coverage. Downloads a pinned Neovim, sandboxes the environment, emits LCOV / Cobertura / JUnit / Coveralls reports. Includes a Neovim-version matrix mode with merged coverage.

## Where this is going

Command-line utilities that pair with Neovim but run outside it, and guides for using these three together. The [Neovim section](/neovim/) has the vocabulary primer if any of the terms above are unfamiliar.
