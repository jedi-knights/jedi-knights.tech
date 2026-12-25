---
title: "nasm-lint — static analysis for NASM assembly"
description: "A static analyzer for NASM assembly that ships as a CLI for local checks, an LSP for editor integration, and a GitHub Action that emits SARIF for the Security tab."
date: 2026-12-25
tags: ["assembly", "nasm", "static-analysis", "lsp", "sarif"]
weight: 80
aliases:
  - /en/projects/nasm-lint/
---

## What it is

**nasm-lint** is a static analyzer for NASM assembly. It ships in three forms:

- a **CLI** for local checks and shell scripts;
- an **LSP** server so your editor shows findings inline, via the same Language Server Protocol everything else uses;
- a **GitHub Action** that emits **SARIF** so findings appear in the repo's Security tab alongside CodeQL and whatever else you run.

The web has a large ecosystem for C / Go / Rust static analysis and almost nothing for the layer below. This closes a bit of that gap.

## Who it's for

Niche by construction. People writing enough NASM that "niche" is where they live: kernel contributors, embedded folks, boot loaders, cryptographic primitives, reverse engineers maintaining patches to disassembly.

## What's shipped today

- **Checks** — register-usage sanity, section mismatches, label hygiene, instruction-length vs. target mode, operand-size mismatches, missing / stray labels, and more.
- **CLI** — one binary, config in TOML.
- **LSP server** — exposes the same checks as diagnostics to any LSP-aware editor.
- **GitHub Action** — SARIF emission so the Security tab shows the findings; SARIF 2.1.0 compliant.
- **Fixers** — a subset of checks ship with safe auto-fixes.

## Status

Active. Reasonable coverage for 64-bit NASM; 32-bit work is tracked in open issues.

## What you'll need

- **NASM** installed (nasm-lint reads what NASM expects, not the other way around).
- Any LSP-aware editor to use the LSP mode.

## Where to get it

[github.com/jedi-knights/nasm-lint](https://github.com/jedi-knights/nasm-lint)
