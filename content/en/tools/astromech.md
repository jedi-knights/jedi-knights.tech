---
title: "astromech — Linux-cron-compatible job scheduler for Go"
description: "A library plus a daemon. OpenTelemetry out of the box, YAML config, per-job overlap policy. Cron, with real observability."
date: 2026-12-25
tags: ["go", "scheduler", "cron", "observability", "yaml"]
weight: 90
aliases:
  - /en/projects/astromech/
---

## What it is

**astromech** is a Linux-cron-compatible job scheduler for Go. Same syntax (`*/5 * * * *`), different runtime: OpenTelemetry out of the box, YAML configuration, and a per-job overlap policy so a slow run never trampled the next trigger.

Ships two ways:

- As a **library** you embed — `astromech.NewScheduler(...)` inside your Go app, no separate process.
- As a **daemon** — one binary, drop it on a host, point it at a YAML file.

## Who it's for

Teams that need "cron with real observability" without taking on a workflow-engine dependency (Airflow / Temporal / Argo). If your jobs are small, your scheduling needs are simple, and you want traces instead of log hunting, this is the fit.

## What's shipped today

- **Cron syntax** — standard five-field, with `@hourly` / `@daily` / `@weekly` shortcuts.
- **YAML config** — one file, one job per block. Hot reload on file change.
- **Overlap policy** per job: `skip` (default — a running job blocks its own next trigger), `queue` (stack subsequent triggers), or `parallel` (let them run concurrently, cap optional).
- **OpenTelemetry** — spans around every job run with job-name, start / end, exit status, and any attributes you emit from inside. Metrics counters for runs / skips / failures per job.
- **Timeouts and retries** — per-job timeout, exponential-backoff retry with max-attempts cap.
- **Health endpoint** — `/healthz` the daemon exposes so load balancers and oncall dashboards can watch it.
- **Jittered cron** — opt-in randomization so twenty hourly jobs don't all fire at `:00`.

## Status

Active.

## What you'll need

- **Go 1.23+** to build.

## Where to get it

[github.com/jedi-knights/astromech](https://github.com/jedi-knights/astromech)
