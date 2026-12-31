---
title: "Scaffolding"
description: "Tools for the shape of a repository: a Go project generator that wires up layout, CI, lint, and releases on day one, plus a library and CLI that scan an existing repository and report its components and workspace layout."
date: 2026-12-31
---

## What this section is about

This part of the site covers tools that deal with **the shape of a repository** rather than the code inside it. Two directions:

- **Writing** one — [scaffit](scaffit/) generates a new Go project with the layout, CI workflows, lint configuration, and release automation already wired together.
- **Reading** one — [repometa](repometa/) scans a repository that already exists and reports what's in it: which directories are buildable units, how the workspaces nest, whether it's a monorepo. [repo](repo/) is the CLI that demonstrates it.

Both directions exist because the first hour of a project and the first hour on an unfamiliar project have the same cost: you don't yet know where anything goes. One tool answers that by deciding for you; the other by telling you what somebody else decided.

Everything here lives on [GitHub](https://github.com/jedi-knights), all MIT-licensed.

## A quick vocabulary for newcomers

- **Scaffolding** — generating the skeleton of a project: directories, config files, a CI pipeline, a lint setup. Everything except the part that makes it *your* project.
- **Hexagonal architecture** — also called ports and adapters. Business logic sits in the middle and knows nothing about HTTP, databases, or the CLI; those live at the edges behind interfaces. Makes the core testable without mocking infrastructure.
- **Monorepo** — one repository holding several independently buildable projects, rather than one repository per project.
- **Workspace** — the mechanism a language's tooling uses to track several related modules in one repository. Go has `go.work`, Cargo has workspace members, npm has workspaces.
- **Component / buildable unit** — one thing in a repository that can be built and shipped on its own. A monorepo with four of them has four components.
- **Library vs. CLI** — a library is code another program imports; a CLI is a program you run from a terminal. `repometa` is the library, `repo` is the CLI over it. Splitting them keeps the library usable by tools that want the data but not the command-line interface.

## What's in this section

### Creating a repository

- [**scaffit**](scaffit/) — a Go utility to consistently scaffold Go projects. Hexagonal layout, CI workflows, lint configuration, and release automation all wired up on day one, so the decisions that are tedious to retrofit are made before there's any code to retrofit them around.

### Reading a repository

- [**repometa**](repometa/) — a bounded Go library that scans a source repository and reports its components and monorepo workspace layout. Deliberately a library with no command-line surface, so it can be a shared dependency for downstream tools.
- [**repo**](repo/) — the demo CLI over `repometa`. Hexagonal Go with cobra and viper. Point it at any repository and it prints the components, workspaces, and monorepo layout the library found. Doubles as the reference consumer that proves the library's API is usable.

## How this relates to the rest

Scaffolding is about a repository's structure at rest. The tools that run *against* that structure on every commit — release automation, commit-message linting, coverage badges — are in [Workflows](/workflows/); `scaffit` generates configuration for several of them. For tools that read source code to report problems rather than structure, see [Analysis](/analysis/).

## Where this is going

`repometa` is language-aware only where it has to be, and that's the growth edge: more languages' workspace conventions, so the same scan works on a repository that isn't Go. On the generation side, the useful next step is scaffolding that can be re-run against an existing project to update the pipeline without clobbering the code.

Everything lives under [github.com/jedi-knights](https://github.com/jedi-knights).
