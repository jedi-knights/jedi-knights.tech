---
title: "api-gateway — configurable Go reverse-proxy gateway"
description: "Rate limiting, circuit breaking, MCP routing, and pluggable middleware — sized to sit in front of a small constellation of services without turning the ops story into a research project."
date: 2026-12-25
tags: ["go", "gateway", "reverse-proxy", "middleware"]
weight: 60
aliases:
  - /en/projects/api-gateway/
---

## What it is

**api-gateway** is a configurable Go reverse-proxy gateway. Rate limiting, circuit breaking, MCP routing, pluggable middleware, and a sensible defaults set that gets you running without a config spelunk.

It is deliberately smaller than Envoy / Kong / Krakend — one Go binary, no plugin runtime, no sidecar. Sized for small-to-medium constellations of services where the gateway should be solved-for-good in an afternoon, not a research project.

## Who it's for

Teams running a handful of services who want a real gateway (not just nginx) without taking on the operational weight of the heavyweight options. Also: anyone running an MCP server mesh who wants one HTTP front door that routes by tool or by tenant.

## What's shipped today

- **Routing** — path, host, method, and header matchers. Weighted splits for canary deployments.
- **Rate limiting** — per-route, per-tenant, per-IP; in-memory for single instances, Redis-backed for multi-instance.
- **Circuit breaking** — half-open probing, configurable failure window, per-upstream tracking.
- **MCP routing** — a dedicated matcher that understands the Model Context Protocol shape so one MCP server endpoint can multiplex several logical servers.
- **Middleware** — built-ins for auth, logging, CORS, request-ID propagation; a plug-in surface for custom middleware without recompiling the gateway.
- **Observability** — OpenTelemetry out of the box, Prometheus-compatible metrics, structured JSON logs.
- **Hot reload** on config change.

## Status

Active. Fronts jk-apex (this website) and the internal MCP server mesh.

## What you'll need

- **Go 1.23+**
- Optional: **Redis** for multi-instance rate limiting

## Where to get it

[github.com/jedi-knights/api-gateway](https://github.com/jedi-knights/api-gateway)
