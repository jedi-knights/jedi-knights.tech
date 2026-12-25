---
title: astromech
description: Linux-cron-compatible job scheduler for Go — library + daemon with OpenTelemetry, YAML config, and per-job overlap policy.
tags: [go, scheduler, cron, observability]
weight: 90
links:
  - label: astromech
    url: https://github.com/jedi-knights/astromech
---

A Linux-cron-compatible job scheduler for Go, shipped as both a library you can embed and a standalone daemon you can drop on a host. OpenTelemetry out of the box, YAML configuration, and a per-job overlap policy so a slow run doesn't trample the next trigger. Sized for teams that need "cron with real observability" without taking on a workflow-engine dependency.
