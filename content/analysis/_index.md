---
title: "Analysis"
description: "Tools that read something you already have — source code or live HTTP traffic — and report what's wrong with it. Go, NASM assembly, and VCL analyzers, plus an RFC-conformance auditor for running APIs."
date: 2026-12-31
---

## What this section is about

This part of the site covers the tools that **read something you already have and tell you what's wrong with it**. Point them at a repository or a running service, and they report findings. You don't write tests for them, you don't reproduce a bug for them, and in three of the four cases you don't even run your program.

Three of these are static analyzers for languages that are under-served by mainstream tooling: Go at the function level, NASM assembly, and VCL. The fourth, [wireaudit](wireaudit/), is the odd one out by design — it probes a *running* API over the wire rather than reading source, because protocol conformance is invisible in source code.

Everything here lives on [GitHub](https://github.com/jedi-knights), all MIT-licensed.

## A quick vocabulary for newcomers

- **Static analysis** — reading source code *without running it* and reporting issues the compiler won't catch: dead code, excess complexity, missing error handling, unsafe patterns.
- **Dynamic analysis** — the opposite: observing a program while it runs. `wireaudit` is the dynamic one here; it needs a live endpoint.
- **Linter vs. analyzer** — a linter mostly checks syntax and style ("you forgot this `error` check"). An analyzer reasons about structure ("this function has six branches and can't be tested without three mocks"). The line is blurry, and the distinction matters most when deciding whether a finding is worth a build failure.
- **LSP** — Language Server Protocol. The standard an editor speaks to get diagnostics, completions, and jump-to-definition from a tool. Ship an LSP and every editor gets support for free.
- **SARIF** — Static Analysis Results Interchange Format. The JSON shape GitHub expects when a tool wants its findings to appear in a repository's Security tab.
- **Assembly** — the human-readable form of machine code. If you want to know *exactly* what the CPU will do, you read the assembly.
- **VCL** — Varnish Configuration Language, the language you write caching and routing logic in on Varnish and Fastly.
- **RFC conformance** — whether a server actually obeys the HTTP specifications it claims to. Mostly about headers, status codes, and caching semantics.

## What's in this section

### Source analyzers

- [**kyber**](kyber/) — function-level Go code-quality analyzer. Scores cyclomatic complexity, testability, and readability per function, for use in CI, a pre-commit hook, or as a quiet nudge in the editor. Complements golangci-lint by scoring the **shape** of code rather than its syntax.
- [**nasm-lint**](nasm-lint/) — static analysis for NASM assembly. Ships three ways: a CLI for local checks, an LSP for editor integration, and a GitHub Action that emits SARIF for the Security tab. Niche by construction — for the people writing enough assembly that "niche" is where they live.
- [**vcl-toolkit**](vcl-toolkit/) — static analysis and a test harness for VCL. The Fastly and Varnish community has deep expertise and surprisingly few open tools; this closes some of that gap.

### Live-traffic auditing

- [**wireaudit**](wireaudit/) — standalone CLI that probes a live HTTP or HTTPS API and reports RFC 9110 / 9111 / 9112 protocol-conformance findings. The quiet class of problems unit tests never catch, because they only show up on the wire.

## How this relates to the rest

Analysis answers "is this correct as written?" If you're looking for the tools that answer "did the tests pass, and which ones are lying to you?", that's [Testing](/testing/). If you want the tool that *writes* a repository rather than reads one, see [scaffit](/scaffolding/scaffit/) in [Scaffolding](/scaffolding/) — and [repometa](/scaffolding/repometa/) reads repositories too, but reports structure rather than findings.

## Where this is going

More analyzers for languages that don't have good ones. The selection criterion is practitioner-density over popularity: a language with ten thousand serious users and no analyzer is a better target than one with ten million users and six.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
