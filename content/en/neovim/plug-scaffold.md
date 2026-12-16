---
title: "plug-scaffold — start a new Neovim plugin with one command"
description: "A project generator that emits a fresh Neovim plugin skeleton — ready to build, test, and release on the first commit."
date: 2026-12-16
tags: ["neovim", "tooling", "scaffold"]
featured_image: "/images/gohugo-default-sample-hero-image.jpg"
---

## What it is

**plug-scaffold** is a command-line tool that creates a new Neovim plugin project in one step. Run `plug-scaffold new my-plugin.nvim`, and you get a working repository with a README, a license, CI wired up, tests that pass, and a layout that already follows the conventions long-lived plugins converge on.

Think of it as `cargo new` for Neovim plugins.

## Who it's for

Anyone starting a new Neovim plugin who doesn't want to spend the first afternoon copying boilerplate from three other repos.

## What you get

- A complete project layout: `lua/`, `plugin/`, `doc/`, `tests/`, `Makefile`, GitHub Actions CI.
- Three opinionated styles to pick from (`--style=omar`, `tj`, or `prime`) — each modeled on a real-world plugin author's conventions.
- A `:checkhealth` module, a named autocommand group, guarded `pcall` requires, and a reload-safe plugin file — all wired up correctly out of the box.
- CI, lint, and test targets that work on the first run.

## How it pairs with plug-audit

Every scaffold emitted by plug-scaffold passes [plug-audit](/neovim/plug-audit/) cleanly from day one — no findings on the first commit. The linter defines the ideal; the scaffolder starts you there.

## Status

Actively maintained. Released as a Go install, pre-built binaries, and a Docker image.

## What you'll need

- Go 1.23 or newer, if installing from source.
- Otherwise: a pre-built binary (Linux, macOS, Windows) or the Docker image.

## Where to get it

[github.com/jedi-knights/plug-scaffold](https://github.com/jedi-knights/plug-scaffold)
