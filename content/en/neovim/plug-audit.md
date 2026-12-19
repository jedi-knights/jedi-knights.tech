---
title: "plug-audit — a code reviewer for your Neovim plugin"
description: "A static analyzer that checks a Neovim plugin repo against the quiet conventions every long-lived plugin ends up following."
date: 2026-12-16
tags: ["neovim", "tooling", "linter"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**plug-audit** is a command-line tool that reads a Neovim plugin repository and reports the small, universal problems a careful reviewer would catch — the kind every plugin author learns the hard way.

Point it at a plugin directory and it prints findings grouped as **Must Fix**, **Should Fix**, and **Consider**, with the file and line to look at and a one-line reason for each.

## Who it's for

Plugin authors who want their repo to behave well before users file issues — and teams that want the same bar enforced in CI.

## What it catches

- **Missing `:checkhealth` modules** — users can't self-diagnose a broken install without one.
- **Unguarded requires of optional peers** — a plugin that hard-requires an optional dependency crashes when the dependency isn't there.
- **Autocommand groups without `{ clear = true }`** — re-sourcing the file silently duplicates every autocommand.
- **Default `<leader>` keymaps in `plugin/`** — the plugin steals keys from the user instead of letting them opt in.
- **Commands that reach into config before `setup()` ran** — nil-indexes at the worst possible moment.
- And more — all encoded as individual rules you can configure, suppress with an inline reason, or disable per-project.

## What you get out

- Human-readable console output for day-to-day use.
- Machine-readable JSON output for CI.
- A single static binary — no Lua runtime, no Neovim install, no vendored dependencies.

## Status

Actively maintained, 95%+ test coverage. Released to Homebrew and as pre-built binaries for Linux, macOS, and Windows.

## What you'll need

- No runtime dependencies — `plug-audit` is a standalone binary.
- A Neovim plugin repository to point it at.

## Where to get it

[github.com/jedi-knights/plug-audit](https://github.com/jedi-knights/plug-audit)
