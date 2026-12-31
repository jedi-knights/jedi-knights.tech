---
title: "Neovim plugins"
description: "Ten plugins you install into Neovim: keymap forensics, an operator-authoring library, help search, an assembly viewer, a YAML parser, and language support for Python and Go."
date: 2026-12-31
tags: ["neovim", "plugins"]
# Excluded from the /neovim/ paginated card grid in layouts/_default/list.html.
# That grid lists projects; this page is a hub pointing at them, and a card for
# it would sit alongside the very pages it links to.
_build:
  list: never
  render: always
---

## What this page is

These are the plugins — add-ons you install **into** Neovim, which then change how the editor behaves. Everything here lives on [GitHub](https://github.com/jedi-knights), all MIT-licensed.

If you want the programs that run *outside* the editor — the ones that lint a plugin repo, generate a new one, or run its tests in CI — those are the [tooling](/neovim/tools/). If you want a whole configured editor rather than parts, that's [yoda.nvim](/neovim/yoda-nvim/).

## General-purpose

- [**keymap-forensics.nvim**](/neovim/keymap-forensics-nvim/) — a debugger for keyboard shortcuts. Tells you which plugin bound a key and which shortcut is hiding another one.
- [**operator.nvim**](/neovim/operator-nvim/) — a small library for plugin authors who want to invent their own keyboard commands without wrestling with Vim's internals.
- [**vimhelp.nvim**](/neovim/vimhelp-nvim/) — a full-text search engine over Neovim's built-in help pages. Search for a concept, not just an exact tag.
- [**asmview.nvim**](/neovim/asmview-nvim/) — compile the function at your cursor to assembly side-by-side with your source, with the asm lines for the current source line highlighted as you navigate. C, C++, Rust, Go.
- [**yaml.nvim**](/neovim/yaml-nvim/) — a YAML parsing API for Lua inside Neovim. Pure Lua, no external dependencies. A library for other plugins.

## Python

- [**python.nvim**](/neovim/python-nvim/) — a one-stop plugin for Python development in Neovim: testing, debugging, formatting, virtual environments, and task runners.
- [**pytest.nvim**](/neovim/pytest-nvim/) — a focused plugin for running the pytest test framework from inside the editor.
- [**invoke.nvim**](/neovim/invoke-nvim/) — runs [Invoke](https://www.pyinvoke.org/) tasks (a Python task runner) from a searchable menu in Neovim.

## Go

- [**go.nvim**](/neovim/go-nvim/) — a full plugin for Go development in Neovim: tests, debugging, formatting, linters, and module management.
- [**go-task.nvim**](/neovim/go-task-nvim/) — runs [Task](https://taskfile.dev) commands (a modern Make replacement) from a searchable menu in Neovim.

## Where this is going

More language-specific plugins — Rust, TypeScript, and Lua tooling are the obvious gaps. The [Neovim section](/neovim/) has the vocabulary primer if any of the terms above are unfamiliar.
