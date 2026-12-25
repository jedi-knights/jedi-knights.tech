---
title: "vcl-toolkit — static analysis and a test harness for VCL"
description: "Static analysis and a test harness for VCL (Varnish Configuration Language). Closes some of the gap between Fastly/Varnish practitioners and the tooling they'd expect from more mainstream languages."
date: 2026-12-25
tags: ["vcl", "varnish", "fastly", "static-analysis", "testing"]
weight: 170
---

## What it is

**vcl-toolkit** is a static analyzer and test harness for **VCL** — the Varnish Configuration Language that drives Fastly, Varnish Cache, and anything else in that lineage.

The Fastly / Varnish community has deep expertise and a VCL codebase that controls real production traffic for a lot of the internet. The surrounding tooling — linting, pre-deploy checks, local test harness — is thinner than the community deserves. This project closes some of that gap.

## Who it's for

Fastly and Varnish operators who maintain non-trivial VCL. Teams whose edge logic is important enough to test, but who have been shipping it with "it compiles" as the only pre-deploy gate.

## What's shipped today

- **Linter** — flag common issues: unreachable states, backend without probes, header mutations that interact badly with downstream `if`-branches, shielding configuration mistakes.
- **Test harness** — write test cases as "given this request, with this cache state, what response does the VCL produce?" Runs against a local Varnish or a Fastly compute-edge simulator.
- **Formatter** — canonical whitespace + brace style; opinionated but stable.
- **CI integration** — exit codes a CI pipeline can gate on, JUnit XML output for test dashboards.

## Status

Active.

## What you'll need

- A local **Varnish** install for the test-harness mode (or a Fastly dev environment).

## Where to get it

[github.com/jedi-knights/vcl-toolkit](https://github.com/jedi-knights/vcl-toolkit)
