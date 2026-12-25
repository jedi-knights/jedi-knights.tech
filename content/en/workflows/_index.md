---
title: "Workflows"
description: "The CI-pipeline utilities — release automation, commit-message linting, coverage badges, test-result publishing, Python setup and publishing — that the rest of the portfolio depends on."
date: 2026-12-25
---

## What this section is about

This part of the site covers the small CI-pipeline utilities that sit underneath the other projects — the ones that run after every commit, cut every release, publish every artifact, and update every badge. Everything here lives on [github.com/jedi-knights](https://github.com/jedi-knights); the licensing is mixed (some MIT, some all-rights-reserved) because several of these started as internal GitHub Actions and the license files haven't been added yet — individual repos are the source of truth.

Each one does one thing. Shaped like a GitHub Action, a stand-alone CLI, or both, so you can run them in any pipeline that lets you call a binary and read exit codes.

## A quick vocabulary for newcomers

- **Semantic release** — an automation pattern that reads your commit messages, decides whether the next release is a patch, minor, or major bump, writes the CHANGELOG entry, tags the commit, and pushes an artifact. Takes the version decision out of a human's hands and puts it on the commit log where it belongs.
- **Conventional Commits** — the commit-message convention semantic-release implementations read. `feat:` triggers a minor bump, `fix:` a patch, `feat!:` or `BREAKING CHANGE:` a major. The format is a soft rule in the message body; the automation does the rest.
- **Commitlint** — a tool that reads a commit message and checks it against the convention above. Runs as a pre-commit hook locally and as a gate in CI so bad messages never reach `main`.
- **Coverage badge** — the "coverage: 87%" image at the top of a repo's README. The number comes from a test-coverage report (LCOV, Cobertura, etc.) and the image lives on shields.io or an equivalent.

## What's in this section

### Semantic release implementations

Three implementations of the semantic-release idea, one per language, each independent so a Go project doesn't need a Node runtime to cut a release:

- [**go-semantic-release**](https://github.com/jedi-knights/go-semantic-release) — Go implementation. One binary, no Node needed.
- [**python-semantic-release**](https://github.com/jedi-knights/python-semantic-release) — Python implementation.
- [**relforge**](https://github.com/jedi-knights/relforge) — a second Python implementation, pure Python with zero native extensions. Written to see how small the semantic-release surface can be if you commit to a minimal dependency set.
- [**detect-semantic-release**](https://github.com/jedi-knights/detect-semantic-release) — a GitHub Action that wraps `go-semantic-release` and exposes the next version / released flag as job outputs, so downstream steps can gate on "did this commit cut a release?"

### Commit-message linting

- [**python-commitlint**](https://github.com/jedi-knights/python-commitlint) — a Python implementation of commitlint. Same rules, no Node dependency when a Python-first project doesn't want one.

### Test-result + coverage publishing

- [**publish-test-results**](https://github.com/jedi-knights/publish-test-results) — a GitHub Action that publishes multi-format test results (JUnit, Allure, custom) as a drilldownable per-test check-run, so a flaky suite's story shows up in the PR check instead of as a log blob.
- [**coverage-badge**](https://github.com/jedi-knights/coverage-badge) — a general-purpose utility for generating a coverage badge from LCOV / Cobertura / Coveralls input.
- [**update-coverage-badge**](https://github.com/jedi-knights/update-coverage-badge) — the GitHub Action that chains it end-to-end: run coverage, generate the shields.io badge, commit back to the repo. One `uses:` line in CI.

### Python setup and publishing

- [**uv-python-setup**](https://github.com/jedi-knights/uv-python-setup) — bootstrap Python + [uv](https://github.com/astral-sh/uv) in one step, with private registry support. The baseline action every Python repo here starts with.
- [**uv-publish**](https://github.com/jedi-knights/uv-publish) — publish Python packages to any PyPI-compatible registry with retry handling, so a transient flakiness on the registry doesn't fail a release run.

## Where this is going

The semantic-release trio keeps tracking Conventional Commits as the spec clarifies. A JavaScript / TypeScript port is on the list but not written yet; most JS projects use `semantic-release/semantic-release` upstream, and that upstream is excellent, so the port is low priority.

New GitHub Actions land when something that was a copy-pasted inline step shows up in a third repo — that's the trigger to extract it into its own Action.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
