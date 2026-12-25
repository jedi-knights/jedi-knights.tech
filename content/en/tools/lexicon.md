---
title: "lexicon — a markdown-native requirements DSL"
description: "A small, intentional language for requirements that reads like markdown, translates to Gherkin and Gauge, and keeps Dev, QA, and Product reading the same requirement the same way."
date: 2026-12-25
tags: ["dsl", "requirements", "bdd", "gherkin", "gauge"]
weight: 130
---

## What it is

**lexicon** is a markdown-native requirements DSL. Write a requirement once in plain markdown with a small, intentional vocabulary; translate it out to Gherkin for Cucumber-style tests, Gauge for Gauge-style tests, or whatever downstream your team already runs.

The usual failure mode of behavior-driven development is that the product requirement, the test file, and the engineer's implementation each slowly drift into different stories. lexicon's bet is that if the requirement is the source — markdown, in the same repo as the code, under the same review discipline — the drift is a lot easier to catch.

## Who it's for

Teams running BDD who are tired of maintaining two versions of each requirement (the "friendly" PRD one and the Gherkin one). Also: teams who want BDD-style traceability without committing to one specific runner forever.

## What's shipped today

- **Markdown-native syntax** — a requirement is a markdown file with specific headings (`## Scenario: ...`) and bullet shapes. Readable by anyone; rejected by the parser if the shape is wrong.
- **Gherkin generator** — produces canonical Gherkin for Cucumber and compatible runners.
- **Gauge generator** — produces Gauge spec files.
- **Linter** — flags requirements that reference undefined steps, scenarios without an outcome, and ambiguous language that would translate differently per target runner.
- **CLI** — one binary; `lexicon lint` + `lexicon translate --target gherkin`.

## Status

Active.

## What you'll need

- A text editor and a markdown preview.
- Optionally, whichever BDD runner you're translating to (Cucumber, Gauge).

## Where to get it

[github.com/jedi-knights/lexicon](https://github.com/jedi-knights/lexicon)
