---
title: "Workflows"
description: "Nine MIT-licensed CI tools you can drop into your own pipeline — eight of them GitHub Actions. Release automation, commit-message linting, coverage badges, test-result publishing, and Python setup and publishing."
date: 2026-12-25
# Lead with what a stranger can take, not with what this portfolio
# depends on. The earlier framing — "utilities that sit underneath the
# other projects" — described these same repos as private plumbing,
# which made the section read as something not worth publishing. All nine
# are public and MIT; eight carry an action.yml. If either count moves,
# fix the description and the opening line with it.
#
# Was ten. python-semantic-release was archived on 2026-12-31: it never
# cut a release, and its repo name, its pyproject `name`, and its
# `python_semantic_release` module directory all collided with the
# canonical upstream, which that module would shadow on sys.path.
---

## What this section is about

Nine small CI tools, all public and MIT-licensed, all free for you to use. **Eight are GitHub Actions** — add a `uses:` line and you have them. The ninth is a Python CLI that runs in any pipeline that lets you call a binary and read an exit code.

Each does exactly one job: cut a release, lint a commit message, publish a test report, draw a coverage badge, bootstrap a Python environment.

They were built for the projects elsewhere on this site and still run on every commit here, which is the useful thing to know about them — none of this is a demo. But none of it is specific to this portfolio either, and nothing here assumes you use any of the rest.

## A quick vocabulary for newcomers

- **Semantic release** — an automation pattern that reads your commit messages, decides whether the next release is a patch, minor, or major bump, writes the CHANGELOG entry, tags the commit, and pushes an artifact. Takes the version decision out of a human's hands and puts it on the commit log where it belongs.
- **Conventional Commits** — the commit-message convention semantic-release implementations read. `feat:` triggers a minor bump, `fix:` a patch, `feat!:` or `BREAKING CHANGE:` a major. The format is a soft rule in the message body; the automation does the rest.
- **Commitlint** — a tool that reads a commit message and checks it against the convention above. Runs as a pre-commit hook locally and as a gate in CI so bad messages never reach `main`.
- **Coverage badge** — the "coverage: 87%" image at the top of a repo's README. The number comes from a test-coverage report (LCOV, Cobertura, etc.) and the image lives on shields.io or an equivalent.

## What's in this section

### Semantic release implementations

Implementations of the semantic-release idea that don't drag a Node runtime into a project that has no other use for one:

- [**go-semantic-release**](https://github.com/jedi-knights/go-semantic-release) — the maintained one, and the one to reach for. A single Go binary, no Node needed, released regularly.
- [**relforge**](https://github.com/jedi-knights/relforge) — a pure-Python take with zero native extensions, written to see how small the semantic-release surface gets on a minimal dependency set. An experiment — it has never cut a release, so treat it as a sketch rather than something to depend on.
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

`go-semantic-release` keeps tracking Conventional Commits as the spec clarifies. A JavaScript / TypeScript port is on the list but not written yet; most JS projects use `semantic-release/semantic-release` upstream, and that upstream is excellent, so the port is low priority.

New GitHub Actions land when something that was a copy-pasted inline step shows up in a third repo — that's the trigger to extract it into its own Action.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
