---
title: "neospec — run Lua tests for Neovim plugins in CI, with coverage"
description: "One Go binary that downloads a pinned Neovim, runs your Lua tests in an isolated sandbox, and produces coverage reports (LCOV, Cobertura, JUnit, Coveralls). Includes a Neovim-version matrix mode with merged coverage."
date: 2026-12-25
tags: ["neovim", "testing", "ci", "coverage", "go"]
---

## What it is

**neospec** is a CI tool for anything Lua that runs inside Neovim. It is a single Go binary that downloads a pinned Neovim, runs your Lua tests in an isolated sandbox on every push, and produces coverage reports in the formats your CI dashboard already speaks — **LCOV, Cobertura XML, JUnit XML, Coveralls JSON**, and a console summary.

## Who it's for

Plugin authors, maintainers of distributions like LazyVim / NvChad / AstroNvim / kickstart.nvim, and anyone shipping a Lua config or module they want tests around.

## The puzzle it replaces

Testing Lua-for-Neovim in CI is a puzzle every project re-solves from scratch:

1. Download a Neovim tarball with `curl`.
2. Extract it. Prepend to `PATH`.
3. `git clone` plenary.nvim into a specific spot on `runtimepath`.
4. Write a `minimal_init.vim` that loads plenary before your tests.
5. Run `nvim --headless -c "PlenaryBustedDirectory tests/" -c "qa!"` and hope the exit code means what you think it means.
6. Ship without a coverage badge — measuring Lua coverage inside `nvim --headless` was never in scope for any of the tools above.

Every Neovim project re-solves that puzzle. It works, it's fragile, and it silently drifts every time upstream Neovim reorganizes a release asset. (They renamed `nvim-linux64.tar.gz` to `nvim-linux-x86_64.tar.gz` at v0.10.4 — did your CI notice?)

neospec is one binary that does the whole puzzle.

## What's shipped today

### The five modes

- **`neospec run`** — replace your test runner. A plenary.busted-compatible DSL (`describe`, `it`, `before_each`, `after_each`, `pending`, the common `assert.*` methods). Move your existing spec files over unchanged.
- **`neospec cover`** — keep your test runner, add coverage. Wraps plenary.busted, mini.test, or any `make test`-style command.
- **`neospec matrix run`** / **`matrix cover`** — runs your suite once per Neovim version and merges coverage. An arm covered on nightly counts as covered in the merged report. The unique feature for distributions and multi-version plugins whose version-gated code paths look dead on any single-version report.
- **`neospec exec`** — pure passthrough runner across multiple Neovim versions. Aggregates exit codes. For sanity-checking "does this still work under nightly" without needing tests.
- **`neospec cache`** — manage the downloaded Neovim binaries.

### Coverage depth

- **Line coverage** via `debug.sethook` — no source annotations required.
- **Branch coverage** — `BRDA/BRF/BRH` in LCOV, `condition-coverage` in Cobertura, flat `branches` in Coveralls. Line-hit-derived by default; optionally exact via `--branch-instrumentation`.
- **Function coverage** — `FN/FNDA/FNF/FNH` in LCOV with real Lua function names recovered from the AST (not `anonymous@42`).

### Sandboxed runs

Every run gets a fresh `XDG_CONFIG_HOME`, `XDG_DATA_HOME`, and `XDG_STATE_HOME` so tests cannot read or corrupt anyone's real Neovim config — the same isolation matters for a one-file plugin and a distribution with hundreds of loaded modules.

### Version pinning

Ask for `stable`, `nightly`, or a specific tag like `v0.10.4`. neospec downloads it once and caches it. No `curl | tar` in your workflow; your CI is reproducible across months.

### GitHub Action

Shipped in the repo. `uses: jedi-knights/neospec@v0` and you're done — no runner installation, no plenary clone, no `minimal_init` boilerplate for the common case.

## What it deliberately isn't

neospec is not a "Neovim testing ecosystem." It does not mock LSP, fake treesitter, or snapshot floating windows — [plenary](https://github.com/nvim-lua/plenary.nvim) and [mini.test](https://github.com/echasnovski/mini.test) already do those things well inside the Neovim runtime, and neospec has no interest in competing with them there.

**neospec's job is the CI plumbing around your tests, not the tests themselves.** If you already use plenary or mini.test, `neospec cover` wraps them and adds coverage without touching how your tests run.

## Status

Active. 87.1% coverage. Used in the CI of the yoda-* ecosystem repos as the reference consumer.

## What you'll need

- A CI runner (GitHub Actions, GitLab CI, local — `uname` and an internet connection is enough).
- Lua tests in a format neospec understands: plenary.busted DSL (for `run`), or any command you can invoke (for `cover`/`exec`).

## Where to get it

[github.com/jedi-knights/neospec](https://github.com/jedi-knights/neospec)
