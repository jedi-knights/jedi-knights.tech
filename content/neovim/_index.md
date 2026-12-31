---
title: "Neovim"
description: "A plain-English tour of the Neovim distribution, plugins, and tools I've built."
date: 2026-08-16
---

## What this section is about

This part of the site is a plain-language tour of the work I've done for **Neovim** — a keyboard-driven code editor that runs in your terminal. Everything here lives on [GitHub](https://github.com/jedi-knights), all MIT-licensed.

If you've never used Neovim, the vocabulary below will help. If you have, skip past it — the good stuff is further down.

## A quick vocabulary for newcomers

- **Neovim** — a text editor that runs in a terminal window. It descends from Vim, which descends from Vi. It's fast, it works over SSH, and it's controlled almost entirely from the keyboard.
- **Plugin** — a small add-on that gives Neovim a new capability. Think "browser extension," but for a code editor.
- **Distribution** — a bundle that combines Neovim with a curated set of plugins, sensible defaults, and a pre-wired configuration. If a plugin is a Chrome extension, a distribution is a whole browser like Brave — same engine, opinionated defaults.
- **LSP (Language Server Protocol)** — the technology that powers autocomplete, jump-to-definition, error underlines, and rename-across-a-project. Editors talk to a "language server" for each programming language.
- **Picker** — an interactive pop-up list you can fuzzy-search. If you've used the Command Palette in VS Code (Ctrl+Shift+P), it's the same idea.
- **Keymap** — a shortcut. `<leader>ff` means "press your leader key, then f, then f."

## What's in this section

Three things, and the difference between them is where the code runs.

### The distribution

[**yoda.nvim**](yoda-nvim/) — my full Neovim distribution. Batteries-included, beginner-friendly, and set up so you can start writing code the day you install it. If a plugin is a browser extension, this is the whole browser.

### The plugins

Ten add-ons that run **inside** Neovim and change how the editor behaves: a keymap debugger, an operator-authoring library, full-text help search, a side-by-side assembly viewer, and a pure-Lua YAML parser — plus dedicated support for Python and Go.

[All ten plugins →](plugins/)

### The tooling

Three programs that run **outside** the editor. What they operate on is a plugin repository rather than your code, so they're for people maintaining a plugin rather than people editing one: a project generator, a static analyzer, and a CI test runner with coverage.

[All three tools →](tools/)

## Where this is going

This section will grow as I publish more plugins, distributions, and command-line tools around Neovim — more language-specific plugins (Rust, TypeScript, Lua tooling) first, then guides for using the pieces together.

If you'd like to follow along or contribute, everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
